<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\BadgeService;
use Illuminate\Http\Request;

class BadgeController extends Controller
{
    public function __construct(protected BadgeService $badgeService)
    {
        $this->badgeService = $badgeService;
    }

    public function allBadges(Request $request)
    {
        return $this->badgeService->allBadges($request);
    }

    public function allBadgesWithOutPagination(Request $request)
    {
        return $this->badgeService->allBadgesWithOutPagination($request);
    }

    public function badgeById($id, Request $request)
    {
        return $this->badgeService->badgeById($id, $request);
    }
}
