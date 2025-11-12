<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\AuthService;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function __construct(protected AuthService $authService)
    {
        $this->authService = $authService;
    }

    public function register(Request $request)
    {
        return $this->authService->register($request);
    }

    public function userCount(Request $request)
    {
        return $this->authService->userCount($request);
    }

    public function userDetails(Request $request, $id)
    {
        return $this->authService->userDetails($id, $request);
    }

    public function guestSignup(Request $request)
    {
        return $this->authService->guestSignup($request);
    }

    public function guestUserRegister(Request $request)
    {
        return $this->authService->guestUserRegister($request);
    }

    public function verifyOtp(Request $request)
    {
        return $this->authService->verifyOtp($request);
    }

    public function login(Request $request)
    {
        return $this->authService->login($request);
    }

    public function sendPasswordOtp(Request $request)
    {
        return $this->authService->sendPasswordOtp($request);
    }

    public function resetPassword(Request $request)
    {
        return $this->authService->resetPassword($request);
    }

    public function resetPasswordWeb(Request $request)
    {
        return $this->authService->resetPasswordWeb($request);
    }

    public function matchOtp(Request $request)
    {
        return $this->authService->matchOtp($request);
    }

    public function logout(Request $request)
    {
        return $this->authService->logout($request);
    }

    public function userProfile($id, Request $request)
    {
        return $this->authService->userProfile($id, $request);
    }

    public function updateProfile(Request $request, $id)
    {
        return $this->authService->updateProfile($request, $id, $request);
    }

    public function deleteAccount($id, Request $request)
    {
        return $this->authService->deleteAccount($id, $request);
    }

    public function dailyLoginTrack(Request $request) 
    {
        return $this->authService->dailyLoginTrack($request);
    }

    public function contactHomePage(Request $request) 
    {
        return $this->authService->contactHomePage($request);
    }

}
