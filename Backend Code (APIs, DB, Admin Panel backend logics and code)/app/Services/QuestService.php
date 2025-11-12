<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{
    Challenge,
    Quest,
    Question,
    QuestionAnswer,
    UserChallenge,
    UserPackage,
    UserQuest,
    UserQuestionAnswer
};
use Exception;
use Illuminate\Support\Facades\Auth;

class QuestService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $achievementService)
    {
        $this->responseService = $responseService;
        $this->achievementService = $achievementService;
    }

    public function quests($request)
    {
        try {

            $quests = Quest::with(["ocean", "userQuest" => function ($q) {
                $q->where("user_id", Auth::user()->id)->where("accuracy", ">=", 80);
            }])
                ->where("ocean_id", $request->ocean_id)
                ->withCount(["correctQuestionAnswers" => function ($q) {
                    $q->where("user_id", Auth::user()->id)->where("is_correct", 1);
                }])
                ->paginate(12);

            return $this->responseService->successResponse($quests, 'Show Quests Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questsWithoutPagination($request)
    {
        try {

            $quests = Quest::with(["ocean", "userQuest" => function ($q) {
                $q->where("user_id", Auth::user()->id)->where("accuracy", ">=", 80);
            }])
                ->where("ocean_id", $request->ocean_id)
                ->withCount(["correctQuestionAnswers" => function ($q) {
                    $q->where("user_id", Auth::user()->id)->where("is_correct", 1);
                }])
                ->get();

            return $this->responseService->successResponse($quests, 'Show Quests Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questionAnswersQuest($request)
    {
        try {

            if ($request->type == "quest") {
                $quests = Quest::byOceanAndLevel($request->ocean_id, $request->level)->first();

                $userQuest = UserQuest::where([
                    "ocean_id" => $request->ocean_id,
                    "user_id" => Auth::user()->id,
                    "quest_id" => $quests->id,
                ])->first();

                if (!empty($userQuest->accuracy)) {
                    if ($userQuest->accuracy < 80 || $userQuest->accuracy > 80) {
                        $userQuest->userQuestQuestionAnswers()->delete();
                    }
                }

                // $count = $quests->questions_count;

                $questionAnswers = Question::with("answers")
                    ->where("ocean_id", $request->ocean_id)
                    ->where("quest_id", $request->quest_id)
                    ->inRandomOrder()
                    ->distinct()
                    ->limit(10)
                    ->get();

                return $this->responseService->successResponse($questionAnswers, 'Show Question Answers Successfully');
            } else if ($request->type == "challenge") {
                $challenge = Challenge::byOceanAndLevel($request->ocean_id, $request->level)->first();

                $userChallenge = UserChallenge::where([
                    "ocean_id" => $request->ocean_id,
                    "user_id" => Auth::user()->id,
                    "challenge_id" => $challenge->id,
                ])->first();

                if (!empty($userQuest->accuracy)) {
                    if ($userChallenge->accuracy < 80 || $userChallenge->accuracy > 80) {
                        $userChallenge->userChallengeQuestionAnswers()->delete();
                    }
                }

                // $count = $challenge->questions_count;

                $questionChallengeAnswers = Question::with("answers")
                    ->where("ocean_id", $request->ocean_id)
                    ->where("challenge_id", $request->challenge_id)
                    ->inRandomOrder()
                    ->distinct()
                    ->limit(10)
                    ->get();

                return $this->responseService->successResponse($questionChallengeAnswers, 'Show Question Answers Successfully');
            }
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addQuestionAnswersQuest($request)
    {
        try {

            $findQuestionAnswer = QuestionAnswer::where("question_id", $request->question_id)
                ->where("id", $request->answer_id)
                ->where("ocean_id", $request->ocean_id)
                ->first();

            if (!$findQuestionAnswer) {
                return $this->responseService->errorResponse(null, 422, "Question answer not found", $request);
            }

            $isCorrect = $findQuestionAnswer->is_correct == 1;

            $validTypes = ['quest', 'challenge'];

            if (in_array($request->type, $validTypes)) {
                $findOrCreateUserQuestionAnswer = UserQuestionAnswer::firstOrNew([
                    "question_id" => $request->question_id,
                    "user_id" => Auth::user()->id,
                    "quest_id" => $request->type == "quest" ? $request->quest_id : null,
                    "challenge_id" => $request->type == "challenge" ? $request->quest_id : null,
                    "source_id" => $request->ocean_id,
                    "type" => $request->type,
                ]);

                $findOrCreateUserQuestionAnswer->is_correct = $isCorrect ? 1 : 0;
                $findOrCreateUserQuestionAnswer->answer_id = $request->answer_id;
                $findOrCreateUserQuestionAnswer->save();

                $message = $isCorrect ? 'Answer is correct' : 'Answer is incorrect';
                $statusCode = $isCorrect ? 200 : 422;

                return $this->responseService->successResponse($findOrCreateUserQuestionAnswer, $message, $statusCode);
            } else {
                return $this->responseService->errorResponse(null, 422, "Invalid type provided", $request);
            }
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function isCompleteQuest($request)
    {
        try {

            $findQuest = Quest::where(["id" => $request->quest_id, "ocean_id" => $request->ocean_id])->first();

            if (empty($findQuest)) {
                return $this->responseService->errorResponse(null, 422, "Quest not found", $request);
            }

            $accuracy = $this->calculateQuestAccuracy(Auth::user()->id, $request->ocean_id, $request->quest_id);
            $finalAccuracy = number_format($accuracy, 2);

            $findUserQuest = UserQuest::where("user_id", Auth::user()->id)
                ->where("ocean_id", $request->ocean_id)
                ->where("quest_id", $request->quest_id)
                ->first();

            if (!empty($findUserQuest)) {

                $findUserQuest->status = "completed";
                $findUserQuest->time = $request->time;
                $findUserQuest->accuracy = $finalAccuracy;
                $findUserQuest->save();

                $this->achievementService->checkAndUnlockBadges(Auth::user());

                $completeQuest = $findUserQuest::with("quest", "ocean")->find($findUserQuest->id);

                return $this->responseService->successResponse($completeQuest, "Complete Quest Successfully");
            }

            $isCompleteQuest = new UserQuest;
            $isCompleteQuest->user_id = Auth::user()->id;
            $isCompleteQuest->ocean_id = $request->ocean_id;
            $isCompleteQuest->quest_id = $request->quest_id;
            $isCompleteQuest->time = $request->time;
            $isCompleteQuest->accuracy = $finalAccuracy;
            $isCompleteQuest->status = "completed";
            $isCompleteQuest->save();

            if ($isCompleteQuest->accuracy >= 80) {

                $rewardPrice = (float) $findQuest->reward_price;

                UserPackage::create([
                    'user_id'    => Auth::user()->id,
                    'amount'     => $rewardPrice,
                    'date' => now()->format("Y-m-d"),
                    'time' => now()->format("H:i:s"),
                    'coin_type' => 'credit',
                    'transaction_type' => 'reward_coins',
                ]);

                $coins = $findQuest->reward_price + Auth::user()->total_coins;
                $user = Auth::user();
                $user->total_coins = $coins;
                $user->save();

                $this->achievementService->checkAndUnlockBadges(Auth::user());
            }

            $completeQuest = $isCompleteQuest::with("quest", "ocean")->find($isCompleteQuest->id);

            return $this->responseService->successResponse($completeQuest, 'Quest Completed Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }
}
