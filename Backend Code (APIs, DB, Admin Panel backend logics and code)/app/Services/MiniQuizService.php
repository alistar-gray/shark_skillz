<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{
    MiniQuiz,
    Question,
    QuestionAnswer,
    Stage,
    UserPackage,
    UserMiniQuiz,
    UserQuestionAnswer,
    UserStar
};
use Exception;
use Illuminate\Support\Facades\Auth;

class MiniQuizService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $achievementService)
    {
        $this->responseService = $responseService;
        $this->achievementService = $achievementService;
    }

    public function miniQuiz($request)
    {
        try {

            $quests = MiniQuiz::with([
                "ocean",
                "stage",
                "questions" => function ($q) {
                    $q->inRandomOrder()->take(3);
                },
                "questions.answers",
                "userMiniQuiz" => function ($q) {
                    $q->where("user_id", Auth::user()->id)
                        ->where("accuracy", ">=", 80);
                }
            ])
                ->where("ocean_id", $request->ocean_id)
                ->where("stage_id", $request->stage_id)
                ->withCount(["correctQuestionAnswers" => function ($q) {
                    $q->where("user_id", Auth::user()->id)
                        ->where("is_correct", 1);
                }])
                ->latest()
                ->first();

            return $this->responseService->successResponse($quests, 'Show Mini Quiz Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questionAnswersMiniQuiz($request)
    {
        try {


            $miniQuiz = MiniQuiz::byOceanAndLevel($request->ocean_id, $request->stage_id)->first();

            $userQuest = UserMiniQuiz::where([
                "ocean_id" => $request->ocean_id,
                "stage_id" => $request->stage_id,
                "user_id" => Auth::user()->id,
                "mini_quiz_id" => $miniQuiz->id,
            ])->first();

            if (!empty($userQuest->accuracy)) {
                if ($userQuest->accuracy < 80 || $userQuest->accuracy > 80) {
                    $userQuest->userQuestQuestionAnswers()->delete();
                }
            }

            // $count = $miniQuiz->questions_count;

            $questionAnswers = Question::with("answers")
                ->where("ocean_id", $request->ocean_id)
                ->where("stage_id", $request->stage_id)
                ->where("mini_quiz_id", $request->mini_quiz_id)
                ->inRandomOrder()
                ->distinct()
                ->take(3)
                ->get();

            return $this->responseService->successResponse($questionAnswers, 'Show Question Answers Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addQuestionAnswersMiniQuiz($request)
    {
        try {

            $findQuestionAnswer = QuestionAnswer::where("question_id", $request->question_id)
                ->where("id", $request->answer_id)
                ->where("ocean_id", $request->ocean_id)
                ->where("stage_id", $request->stage_id)
                ->first();

            if (!$findQuestionAnswer) {
                return $this->responseService->errorResponse(null, 422, "Question answer not found", $request);
            }

            $isCorrect = $findQuestionAnswer->is_correct == 1;

            $findOrCreateUserQuestionAnswer = UserQuestionAnswer::firstOrNew([
                "question_id" => $request->question_id,
                "user_id" => Auth::user()->id,
                "mini_quiz_id" => $request->mini_quiz_id,
                "stage_id" => $request->stage_id,
                "source_id" => $request->ocean_id,
                "type" => "miniquiz",
            ]);

            $findOrCreateUserQuestionAnswer->is_correct = $isCorrect ? 1 : 0;
            $findOrCreateUserQuestionAnswer->answer_id = $request->answer_id;
            $findOrCreateUserQuestionAnswer->save();

            $message = $isCorrect ? 'Answer is correct' : 'Answer is incorrect';
            $statusCode = $isCorrect ? 200 : 422;

            return $this->responseService->successResponse($findOrCreateUserQuestionAnswer, $message, $statusCode);
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function isCompleteMiniQuiz($request)
    {
        try {

            $findMiniQuiz = MiniQuiz::where([
                "id" => $request->mini_quiz_id,
                "ocean_id" => $request->ocean_id,
                "stage_id" => $request->stage_id
            ])->first();

            if (empty($findMiniQuiz)) {
                return $this->responseService->errorResponse(null, 422, "Mini Quiz not found", $request);
            }

            $userAnswers = UserQuestionAnswer::where([
                "user_id" => Auth::user()->id,
                "source_id" => $request->ocean_id,
                "mini_quiz_id" => $request->mini_quiz_id,
                "stage_id" => $request->stage_id,
            ])->get();

            $correctAnswers = $userAnswers->where('is_correct', 1)->count();

            $accuracy = $this->calculateMiniQuizAccuracy(Auth::user()->id, $request->ocean_id, $request->mini_quiz_id, $request->stage_id);
            $finalAccuracy = number_format($accuracy, 2);

            $stars = $correctAnswers;
            $stars = min($stars, 3);

            UserQuestionAnswer::where([
                "user_id" => Auth::user()->id,
                "source_id" => $request->ocean_id,
                "mini_quiz_id" => $request->mini_quiz_id,
                "stage_id" => $request->stage_id,
            ])->delete();

            UserStar::updateOrCreate(
                [
                    'user_id' => Auth::user()->id,
                    'ocean_id' => $request->ocean_id,
                    'mini_quiz_id' => $request->mini_quiz_id,
                    'stage_id' => $request->stage_id,
                ],
                [
                    'stars' => $stars,
                ]
            );

            $findUserQuest = UserMiniQuiz::where([
                "user_id" => Auth::user()->id,
                "ocean_id" => $request->ocean_id,
                "mini_quiz_id" => $request->mini_quiz_id,
                "stage_id" => $request->stage_id
            ])->first();

            $findStage = Stage::where([
                "ocean_id" => $request->ocean_id,
                "id" => $request->stage_id
            ])->first();

            if ($findUserQuest) {
                $findUserQuest->update([
                    'status' => 'completed',
                    'stars' => $stars,
                    'accuracy' => $finalAccuracy,
                    'spend_coins' => $findStage->coin_cost ?? 0,
                ]);

                $this->achievementService->checkAndUnlockBadges(Auth::user());

                $completeQuest = $findUserQuest->load("miniquiz", "stage", "ocean");

                $rewardPrice =  (float) 20;

                $completeQuest["reward_price"] = (float) 0;

                return $this->responseService->successResponse($completeQuest, "Complete Quest Successfully");
            }

            if ($correctAnswers >= 2) {

                $isCompleteMiniQuiz = UserMiniQuiz::create([
                    'user_id' => Auth::user()->id,
                    'ocean_id' => $request->ocean_id,
                    'mini_quiz_id' => $request->mini_quiz_id,
                    'stage_id' => $request->stage_id,
                    'stars' => $stars,
                    'accuracy' => $finalAccuracy,
                    'spend_coins' => $findStage->coin_cost ?? 0,
                    'status' => 'completed'
                ]);

                $rewardPrice =  (float) 20;

                UserPackage::create([
                    'user_id' => Auth::user()->id,
                    'amount' => $rewardPrice,
                    'date' => now()->format("Y-m-d"),
                    'time' => now()->format("H:i:s"),
                    'coin_type' => 'credit',
                    'transaction_type' => 'reward_coins',
                ]);

                $user = Auth::user();
                $user->increment('total_coins', $rewardPrice);

                $this->achievementService->checkAndUnlockBadges($user);

                $isCompleteMiniQuiz["reward_price"] = $rewardPrice;

                return $this->responseService->successResponse($isCompleteMiniQuiz, 'Quest Completed Successfully');
            }

            $isCompleteMiniQuiz = [
                'user_id' => Auth::user()->id,
                'ocean_id' => $request->ocean_id,
                'mini_quiz_id' => $request->mini_quiz_id,
                'stage_id' => $request->stage_id,
                'stars' => $stars,
                'accuracy' => $finalAccuracy,
                'spend_coins' => $findStage->coin_cost ?? 0,
                'status' => 'completed',
                'reward_price' => 0,
            ];

            return $this->responseService->successResponse($isCompleteMiniQuiz, 'Quest Completed Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }
}
