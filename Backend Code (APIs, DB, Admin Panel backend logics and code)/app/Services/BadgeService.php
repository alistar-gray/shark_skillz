<?php

namespace App\Services;

use App\Events\PopUpBadge;
use App\Http\Traits\HelperFunction;
use App\Models\{Badge, Leaderboard, User, UserBadge, UserLogin, UserPackage};
use Carbon\Carbon;
use Exception;
use Illuminate\Support\Facades\Auth;

class BadgeService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService)
    {
        $this->responseService = $responseService;
    }

    public function checkAndUnlockBadges(User $user)
    {
        $badges = Badge::all();

        foreach ($badges as $badge) {
            if ($badge->is_global || $badge->user_id === $user->id) {
                if ($this->meetsCriteria($user, $badge)) {
                    if (!$user->badges->contains($badge)) {
                        $user->badges()->attach($badge->id, ['rewarded' => false]);
                        $this->awardBadgeReward($user, $badge);
                        event(new PopUpBadge($badge, $user));
                    }
                }
            }
        }
    }

    private function meetsCriteria(User $user, Badge $badge): bool
    {
        switch ($badge->goal_type) {
            case 'stage':
                return $this->hasStageBadge($user, $badge);

            case 'ocean':
                return $this->hasOceanBadge($user, $badge);

            case 'quiz':
                return $this->hasQuizBadge($user, $badge);

            case 'challenge_quest':
                return $this->hasChallengeBadge($user, $badge);

            case 'leaderboard':
                return $this->meetsLeaderboardCriteria($user, $badge);

            case 'streak':
                return $this->checkAndAwardStreakBadges($user, $badge);

            case 'quest':
                return $this->hasQuestBadge($user, $badge);

            case 'coins_balance':
                return $this->hasSharkCoinsBadge($user, $badge);

            case 'coins_purchase':
                return $this->hasPurchaseSharkCoinsBadge($user, $badge);

            default:
                return false;
        }
    }

    private function awardBadgeReward(User $user, Badge $badge)
    {
        $pivot = $user->badges()->wherePivot('badge_id', $badge->id)->first()->pivot;
        
        if (!$pivot->rewarded) {
            $user->total_coins += $badge->coins_reward;
            $user->save();

            $user->badges()->updateExistingPivot($badge->id, ['rewarded' => true]);

            UserPackage::updateOrCreate(
                [
                    'user_id'    => $user->id,
                    'badge_id' => $badge->id,
                    'amount'     => $badge->coins_reward,
                    'date'       => now()->format("Y-m-d"),
                    'time'       => now()->format("H:i:s"),
                    'coin_type'  => 'credit',
                    'transaction_type' => 'reward_coins',
                ]
            );
        }
    }

    private function hasStageBadge(User $user, Badge $badge): bool
    {
        if ($badge->number_of_stages == 1) {
            return $user->stages()->exists();
        }

        if ($badge->number_of_stages == 10) {
            return $user->stages()->where('ocean_id', $badge->source_id)->count() >= 10;
        }

        if ($badge->number_of_stages == 15) {
            return $user->stages()->where('ocean_id', $badge->source_id)->count() == 15;
        }

        return false;
    }

    private function hasQuestBadge(User $user, Badge $badge): bool
    {
        $questCount = $user->whereHas('userQuests.quest', function ($q) use ($badge) {
            $q->where("level", $badge->level);
        })
            ->where("id", Auth::user()->id)
            ->count();

        return $questCount >= $badge->number_of_quests;
    }

    private function hasSharkCoinsBadge(User $user, Badge $badge): bool
    {

        $hasSharkCoinsBadge = $user->where("id", Auth::user()->id)
            ->where('total_coins', '>=', $badge->required_sharkcoins)
            ->count();

        if ($hasSharkCoinsBadge > 0) {
            return true;
        }

        return false;
    }

    private function hasPurchaseSharkCoinsBadge(User $user, Badge $badge): bool
    {
        $hasPurchaseSharkCoinsBadge = $user->purchaseCoins()->count();

        if ($hasPurchaseSharkCoinsBadge > 0) {
            return true;
        }

        return false;
    }

    private function hasOceanBadge(User $user, Badge $badge): bool
    {
        $completedStagesInOcean = $user->stages()
            ->where("ocean_id", $badge->source_id)
            ->count();

        return $completedStagesInOcean >= $badge->number_of_stages;
    }

    private function hasQuizBadge(User $user, Badge $badge): bool
    {
        $highQuizScores = $user->quizzes()
            ->where('accuracy', '>=', 80)
            ->where("ocean_id", $badge->source_id)
            ->count();

        if ($highQuizScores >= $badge->number_of_oceans) {
            return true;
        }

        return false;
    }

    private function hasChallengeBadge(User $user, Badge $badge): bool
    {
        $highChallengeScore = $user->challengeQuest()
            ->join('challenges', 'user_challenges.challenge_id', '=', 'challenges.id')
            ->max('challenges.reward_price');

        if ($highChallengeScore !== null && $highChallengeScore >= $badge->challenge_points) {
            return true;
        }

        return false;
    }

    private function meetsLeaderboardCriteria(User $user, Badge $badge): bool
    {
        $rank = $this->getUserRankInLeaderboard($user);

        if ($badge->goal_name === 'Challenge Podium' && $rank <= 3) {
            return true;
        }

        if ($badge->goal_name === 'Challenge Champion' && $rank === 1) {
            return true;
        }

        return false;
    }

    private function checkAndAwardStreakBadges(User $user, Badge $badge): bool
    {
        $streakDays = UserLogin::where('user_id', $user->id)
            ->whereBetween('login_date', [Carbon::now()->subDays($badge->number_of_days - 1)->toDateString(), Carbon::now()->toDateString()])
            ->count();

        return $streakDays >= $badge->number_of_days;
    }

    private function getUserRankInLeaderboard(User $user): int
    {
        return Leaderboard::where('user_id', $user->id)->pluck('position')->first() ?? 999;
    }

    public function allBadges($request)
    {
        try {

            $allBadges = Badge::where("user_id", 0)->with(["userBadge" => function ($q) {
                $q->where("user_id", Auth::user()->id);
            }])
                ->paginate(12);

            return $this->responseService->successResponse($allBadges, 'Badges retrieved successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function allBadgesWithOutPagination($request)
    {
        try {

            $allBadges = Badge::where("user_id", 0)->with(["userBadge" => function ($q) {
                $q->where("user_id", Auth::user()->id);
            }])
                ->get();

            return $this->responseService->successResponse($allBadges, 'Badges retrieved successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function updateBadgeProgress($userId, $badgeId)
    {
        $badge = Badge::find($badgeId);
        $completedStages = UserBadge::where('user_id', $userId)
            ->where('badge_id', $badgeId)
            ->value('completed_stages');

        $completionPercentage = ($completedStages / $badge->total_stages) * 100;

        UserBadge::updateOrCreate(
            ['user_id' => $userId, 'badge_id' => $badgeId],
            ['completion_percentage' => $completionPercentage]
        );
    }

    public function badgeById($id, $request)
    {
        try {

            $badgeById = Badge::with(['userBadge' => function ($q) {
                $q->where('user_id', Auth::user()->id);
            }])->find($id);

            if ($badgeById) {
                $completionPercentage = $badgeById->userBadge ? $badgeById->userBadge->completion_percentage : 0;

                $badgeData = [
                    'badge' => $badgeById,
                    'completion_percentage' => $completionPercentage,
                ];

                return $this->responseService->successResponse($badgeData, 'Badge retrieved successfully');
            }

            return $this->responseService->errorResponse('Badge not found', 404, "Not Found", $request);
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }
}
