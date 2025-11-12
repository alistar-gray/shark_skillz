<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\QuestService;
use Illuminate\Http\Request;

class QuestController extends Controller
{
    public function __construct(protected QuestService $questService)
    {
        $this->questService = $questService;
    }
    
    public function quests(Request $request) 
    {
        return $this->questService->quests($request);
    }

    public function questsWithoutPagination(Request $request) 
    {
        return $this->questService->questsWithoutPagination($request);
    }

    public function questionAnswersQuest(Request $request) 
    {
        return $this->questService->questionAnswersQuest($request);
    }

    public function addQuestionAnswersQuest(Request $request) 
    {
        return $this->questService->addQuestionAnswersQuest($request);
    }

    public function isCompleteQuest(Request $request) 
    {
        return $this->questService->isCompleteQuest($request);
    }
}
