<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\TopicService;
use Illuminate\Http\Request;

class TopicController extends Controller
{
    public function __construct(protected TopicService $topicService)
    {
        $this->topicService = $topicService;
    }

    public function addTopic(Request $request)
    {
        return $this->topicService->addTopic($request);
    }

    public function topics(Request $request)
    {
        return $this->topicService->topics($request);
    }

    public function userTopics(Request $request)
    {
        return $this->topicService->userTopics($request);
    }
}
