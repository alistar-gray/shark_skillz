<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{Challenge, Leaderboard, UserChallenge, UserPackage};
use Exception;
use Illuminate\Support\Facades\Auth;

class ChallengeService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $achievementService)
    {
        $this->responseService = $responseService;
        $this->achievementService = $achievementService;
    }

    public function challenges($request)
    {
        try {

            $quests = Challenge::with(["ocean", "userChallenge" => function ($q) {
                $q->where("user_id", Auth::user()->id)->where("accuracy", ">=", 80);
            }])
                ->where("ocean_id", $request->ocean_id)
                ->withCount(["correctQuestionAnswers" => function ($q) {
                    $q->where("user_id", Auth::user()->id)->where("is_correct", 1);
                }])
                ->paginate(12);

            return $this->responseService->successResponse($quests, 'Show Challenges Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function challengesWithoutPagination($request)
    {
        try {

            $quests = Challenge::with(["ocean", "userChallenge" => function ($q) {
                $q->where("user_id", Auth::user()->id)->where("accuracy", ">=", 80);
            }])
                ->where("ocean_id", $request->ocean_id)
                ->withCount(["correctQuestionAnswers" => function ($q) {
                    $q->where("user_id", Auth::user()->id)->where("is_correct", 1);
                }])
                ->get();

            return $this->responseService->successResponse($quests, 'Show Challenges Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function isCompleteChallenge($request)
    {
        try {

            $findChallenge = Challenge::where(["ocean_id" => $request->ocean_id])->first();

            if (empty($findChallenge)) {
                return $this->responseService->errorResponse(null, 422, "Challenge not found", $request);
            }

            $accuracy = $this->calculateChallengeAccuracy(Auth::user()->id, $request->ocean_id, $request->challenge_id);
            $finalAccuracy = number_format($accuracy, 2);

            $findUserChallenge = UserChallenge::where("user_id", Auth::user()->id)
                ->where("ocean_id", $request->ocean_id)
                ->where("challenge_id", $request->challenge_id)
                ->first();

            if (!empty($findUserChallenge)) {
                $findUserChallenge->status = "completed";
                $findUserChallenge->time = $request->time;
                $findUserChallenge->accuracy = $finalAccuracy;
                $findUserChallenge->save();

                $this->achievementService->checkAndUnlockBadges(Auth::user());

                $completeChallenge = $findUserChallenge::with("challenge", "ocean")->find($findUserChallenge->id);

                return $this->responseService->successResponse($completeChallenge, "Challenge Completed Successfully");
            }

            $isCompleteChallenge = new UserChallenge;
            $isCompleteChallenge->user_id = Auth::user()->id;
            $isCompleteChallenge->ocean_id = $request->ocean_id;
            $isCompleteChallenge->challenge_id = $request->challenge_id;
            $isCompleteChallenge->time = $request->time;
            $isCompleteChallenge->accuracy = $finalAccuracy;
            $isCompleteChallenge->status = "completed";
            $isCompleteChallenge->save();

            if ($isCompleteChallenge->accuracy >= 80) {
                // $coins = $findChallenge->reward_price + Auth::user()->total_coins;
                // $user = Auth::user();
                // $user->total_coins = $coins;
                // $user->save();

                // $rewardPrice = (float) $findChallenge->reward_price;

                // UserPackage::create([
                //     'user_id'    => Auth::user()->id,
                //     'amount'     => $rewardPrice,
                //     'date' => now()->format("Y-m-d"),
                //     'time' => now()->format("H:i:s"),
                //     'coin_type' => 'credit',
                //     'transaction_type' => 'reward_coins',
                // ]);

                $this->achievementService->checkAndUnlockBadges(Auth::user());
            }

            $this->updateLeaderboard($request->ocean_id);

            $completeChallenge = $isCompleteChallenge::with("challenge", "ocean")->find($isCompleteChallenge->id);

            return $this->responseService->successResponse($completeChallenge, 'Challenge Completed Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    protected function updateLeaderboard($oceanId)
    {
        $userQuests = UserChallenge::where("ocean_id", $oceanId)
            ->where("status", "completed")
            ->orderBy('accuracy', 'desc')
            ->orderBy('time', 'asc')
            ->get();

        foreach ($userQuests as $index => $userQuest) {
            Leaderboard::updateOrCreate(
                [
                    'user_id' => $userQuest->user_id,
                    'ocean_id' => $userQuest->ocean_id
                ],
                [
                    'challenge_id' => $userQuest->challenge_id,
                    'accuracy' => $userQuest->accuracy,
                    'time' => $userQuest->time,
                    'position' => $index + 1
                ]
            );
        }
    }

    public function leaderboard($request)
    {
        try {

            $oceanId = $request->input('ocean_id');

            $accuracyWeight = 0.7;
            $timeWeight = 0.3;
            $maxTime = 120;

            $leaderboard = Leaderboard::with("ocean", "challenge", "user.profilePicture")
                ->where(function ($q) use ($oceanId) {
                    $q->where("ocean_id", $oceanId)
                        ->whereHas("user", function ($q) {
                            $q->whereNull("deleted_at");
                        });
                })
                ->selectRaw('*, 
                    ROUND(((' . $accuracyWeight . ' * (accuracy / 100)) + 
                    (' . $timeWeight . ' * (1 - (time / ' . $maxTime . ')))) * 100, 2) as score')
                ->orderBy('score', 'desc')
                ->get();

            return $this->responseService->successResponse($leaderboard, 'Show Leaderboard Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public function leaderboardPagination($request)
    {
        try {

            $oceanId = $request->input('ocean_id');

            $accuracyWeight = 0.7;
            $timeWeight = 0.3;
            $maxTime = 120;

            $leaderboard = Leaderboard::with("ocean", "challenge", "user.profilePicture")
                ->where(function ($q) use ($oceanId) {
                    $q->where("ocean_id", $oceanId)
                        ->whereHas("user", function ($q) {
                            $q->whereNull("deleted_at");
                        });
                })
                ->selectRaw('*, 
                    ROUND(((' . $accuracyWeight . ' * (accuracy / 100)) + 
                    (' . $timeWeight . ' * (1 - (time / ' . $maxTime . ')))) * 100, 2) as score')
                ->orderBy('score', 'desc')
                ->paginate(6);

            return $this->responseService->successResponse($leaderboard, 'Show Leaderboard Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }
}
