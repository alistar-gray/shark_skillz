<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\OceanService;
use Illuminate\Http\Request;

class OceanController extends Controller
{
    public function __construct(protected OceanService $oceanService)
    {
        $this->oceanService = $oceanService;
    }

    public function oceans(Request $request) 
    {
        return $this->oceanService->oceans($request);
    }

    public function stages(Request $request) 
    {
        return $this->oceanService->stages($request);
    }

    public function questionAnswers(Request $request) 
    {
        return $this->oceanService->questionAnswers($request);
    }

    public function addQuestionAnswers(Request $request) 
    {
        return $this->oceanService->addQuestionAnswers($request);
    }

    public function isCompleteQuiz(Request $request) 
    {
        return $this->oceanService->isCompleteQuiz($request);
    }

    public function isCompleteLesson(Request $request) 
    {
        return $this->oceanService->isCompleteLesson($request);
    }

    public function userSelectedOption(Request $request) 
    {
        return $this->oceanService->userSelectedOption($request);
    }

    public function userOcean(Request $request) 
    {
        return $this->oceanService->userOcean($request);
    }

    public function showUserOceans(Request $request) 
    {
        return $this->oceanService->showUserOceans($request);
    }

    public function singleOcean(Request $request) 
    {
        return $this->oceanService->singleOcean($request);
    }

    public function startQuizDeductCoins(Request $request)
    {
        return $this->oceanService->startQuizDeductCoins($request); 
    }

    public function lessons(Request $request)
    {
        return $this->oceanService->lessons($request); 
    }

    public function getCoins(Request $request)
    {
        return $this->oceanService->getCoins($request); 
    }
}
