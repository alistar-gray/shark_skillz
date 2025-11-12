<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{Question, UserQuestionAnswer};
use Exception;
use Illuminate\Support\Facades\Auth;

class TopicService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService)
    {
        $this->responseService = $responseService;
    }

    public function addTopic($request)
    {
        try {
                
            $userId = Auth::user()->id;
            $questionIds = $request->input('question_id');
            $answers = $request->input('answer');

            // $findUserQuestionAnswers = UserQuestionAnswer::where("user_id", Auth::user()->id)->first();

            // if(!empty($findUserQuestionAnswers)) 
            // {
            //     return $this->responseService->errorResponse(null, 422, "Topics are already selected", $request);
            // }
            
            foreach ($questionIds as $index => $questionId) {
                $findQuestion = Question::where("type", "user_profile")->where("id", $questionId)->first();

                if (!empty($findQuestion)) {
                    foreach ($answers[$index] as $value) {
                        if (!empty($value)) {
                            $createTopic = new UserQuestionAnswer;
                            $createTopic->user_id = $userId;
                            $createTopic->source_id = $value;
                            $createTopic->question_id = $questionId;
                            $createTopic->type = "user_profile";
                            $createTopic->save();
                        }
                    }
                }
            }

            $findQuestions = Question::with("answers")->whereIn("id", $questionIds)->get();

            return $this->responseService->successResponse($findQuestions, 'Topics Added Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public function topics($request)
    {
        try {

            $getTopics = Question::with("answers")
                ->where("type", "user_profile")
                ->whereNot("id", 1)
                ->orderBy("qst_no", "ASC")
                ->get();

            return $this->responseService->successResponse($getTopics, 'Show Topics Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function userTopics($request)
    {
        try {

            $userQuestionAnswers = UserQuestionAnswer::with(['question', 'answer'])
                ->get();

                $questions = $userQuestionAnswers->groupBy('question_id')->map(function ($group) {
                    $question = $group->first()->question;
                    $answers = $group->map(function ($item) {
                        return $item->answer;
                    });
            
                    return [
                        'id' => $question->id,
                        'qst_no' => $question->qst_no,
                        'question' => $question->question,
                        'stage_id' => $question->stage_id,
                        'ocean_id' => $question->ocean_id,
                        'type' => $question->type,
                        'created_at' => $question->created_at,
                        'updated_at' => $question->updated_at,
                        'answers' => $answers->values()
                    ];
                })->values();

            return $this->responseService->successResponse($questions, 'Show Topics Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }
}
