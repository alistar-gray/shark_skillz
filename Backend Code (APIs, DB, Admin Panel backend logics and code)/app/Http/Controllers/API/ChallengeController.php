<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\ChallengeService;
use Illuminate\Http\Request;

class ChallengeController extends Controller
{
    public function __construct(protected ChallengeService $challengeService)
    {
        $this->challengeService = $challengeService;
    }

    public function challenges(Request $request) 
    {
        return $this->challengeService->challenges($request);
    }

    public function challengesWithoutPagination(Request $request) 
    {
        return $this->challengeService->challengesWithoutPagination($request);
    }

    public function isCompleteChallenge(Request $request)
    {
        return $this->challengeService->isCompleteChallenge($request);
    }

    public function leaderboard(Request $request) 
    {
        return $this->challengeService->leaderboard($request);
    }

    public function leaderboardPagination(Request $request) 
    {
        return $this->challengeService->leaderboardPagination($request);
    }

}
