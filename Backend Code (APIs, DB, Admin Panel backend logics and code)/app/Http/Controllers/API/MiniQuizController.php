<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\MiniQuizService;
use Illuminate\Http\Request;

class MiniQuizController extends Controller
{
    public function __construct(protected MiniQuizService $miniQuizService)
    {
        $this->miniQuizService = $miniQuizService;
    }
    
    public function miniQuiz(Request $request) 
    {
        return $this->miniQuizService->miniQuiz($request);
    }

    public function questionAnswersMiniQuiz(Request $request) 
    {
        return $this->miniQuizService->questionAnswersMiniQuiz($request);
    }

    public function addQuestionAnswersMiniQuiz(Request $request) 
    {
        return $this->miniQuizService->addQuestionAnswersMiniQuiz($request);
    }

    public function isCompleteMiniQuiz(Request $request) 
    {
        return $this->miniQuizService->isCompleteMiniQuiz($request);
    }
}
