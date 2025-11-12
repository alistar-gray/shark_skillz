<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{
    Lesson,
    Ocean,
    Question,
    QuestionAnswer,
    Stage,
    UserAchievement,
    UserCoin,
    UserLesson,
    UserMiniQuiz,
    UserOcean,
    UserOceanPercentage,
    UserPackage,
    UserQuestionAnswer,
    UserSelectedOption
};
use Carbon\Carbon;
use Exception;
use Illuminate\Support\Facades\Auth;

class OceanService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $achievementService)
    {
        $this->responseService = $responseService;
        $this->achievementService = $achievementService;
    }

    public function oceans($request)
    {
        try {

            $oceans = Ocean::with([
                "completionPercentage.completedStages" => function ($q) {
                    $q->where("user_id", Auth::user()->id);
                },
                "userSelectedOption" => function ($q) {
                    $q->where("user_id", Auth::user()->id);
                },
            ])
                ->get();

            $oceans->map(function ($ocean) {
                UserOceanPercentage::updateOrCreate(
                    [
                        'user_id' => Auth::user()->id,
                        'ocean_id' => $ocean->id,
                    ],
                );
                $ocean->load('completionPercentage');
                return $ocean;
            });

            return $this->responseService->successResponse($oceans, 'Show Oceans Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function stages($request)
    {
        try {

            $stages = Stage::with(["userStars" => function ($q) {
                $q->where("user_id", Auth::user()->id);
            }])->where("ocean_id", $request->ocean_id)
                ->get();

            $stages->map(function ($stage) use ($request) {
                $stageCompleted = $stage->isStageComplete()->where("ocean_id", $request->ocean_id)->where("user_id", Auth::user()->id)->first();

                $stage['is_stage_complete'] = !empty($stageCompleted) ? $stage->isStageComplete : null;

                return $stage;
            });

            return $this->responseService->successResponse($stages, 'Show Stages Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questionAnswers($request)
    {
        try {

            $questionAnswers = Question::with("answers")
                ->where("lesson_id", $request->lesson_id)
                ->where("stage_id", $request->stage_id)
                ->where("ocean_id", $request->ocean_id)
                ->inRandomOrder()
                ->first();

            return $this->responseService->successResponse($questionAnswers, 'Show Question Answers Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addQuestionAnswers($request)
    {
        try {

            $findQuestionAnswer = QuestionAnswer::where("question_id", $request->question_id)
                ->where("id", $request->answer_id)
                ->where("lesson_id", $request->lesson_id)
                ->where("ocean_id", $request->ocean_id)
                ->where("stage_id", $request->stage_id)
                ->first();

            if (!$findQuestionAnswer) {
                return $this->responseService->errorResponse(null, 422, "Question answer not found", $request);
            }

            $isCorrect = $findQuestionAnswer->is_correct == 1;

            $addQuestionAnswer = new UserQuestionAnswer;
            $addQuestionAnswer->question_id = $findQuestionAnswer->question_id;
            $addQuestionAnswer->is_correct = $isCorrect ? 1 : 0;
            $addQuestionAnswer->user_id = Auth::user()->id;
            $addQuestionAnswer->lesson_id = $request->lesson_id;
            $addQuestionAnswer->answer_id = $request->answer_id;
            $addQuestionAnswer->stage_id = $request->stage_id;
            $addQuestionAnswer->source_id = $request->ocean_id;
            $addQuestionAnswer->type = "ocean";
            $addQuestionAnswer->save();
            $result = $addQuestionAnswer;

            $message = $isCorrect ? 'Answer is correct' : 'Answer is incorrect';
            $statusCode = $isCorrect ? 200 : 422;

            return $this->responseService->successResponse($result, $message, $statusCode);
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function isCompleteQuiz($request)
    {
        try {

            $finalAccuracy = UserMiniQuiz::where('ocean_id', $request->ocean_id)
                ->where('stage_id', $request->stage_id)
                ->where('user_id', Auth::user()->id)
                ->avg('accuracy');

            $stars = $this->calculateStars($request->stage_id, $request->ocean_id);

            $findStage = Stage::where(["ocean_id" => $request->ocean_id, "id" => $request->stage_id])->first();

            $isCompleteQuiz = new UserAchievement;

            if ($finalAccuracy >= 80) {
                $isCompleteQuiz->user_id = Auth::user()->id;
                $isCompleteQuiz->start_date_time = Carbon::now()->subSeconds($request->time);
                $isCompleteQuiz->end_date_time = Carbon::now();
                $isCompleteQuiz->stars = $stars;
                $isCompleteQuiz->ocean_id = $request->ocean_id;
                $isCompleteQuiz->accuracy = $finalAccuracy;
                $isCompleteQuiz->time = $request->time;
                $isCompleteQuiz->spend_coins = $findStage->coin_cost;
                $isCompleteQuiz->stage_id = $findStage->id;
                $isCompleteQuiz->save();

                $user = Auth::user();
                $user->total_coins += 20;
                $user->save();

                UserPackage::create([
                    'user_id'    => Auth::user()->id,
                    'amount'     => 20,
                    'date' => now()->format("Y-m-d"),
                    'time' => now()->format("H:i:s"),
                    'coin_type' => 'credit',
                    'transaction_type' => 'reward_coins',
                ]);

                $this->achievementService->checkAndUnlockBadges(Auth::user());
            } else {
                $isCompleteQuiz->user_id = Auth::user()->id;
                $isCompleteQuiz->start_date_time = Carbon::now()->subSeconds($request->time);
                $isCompleteQuiz->end_date_time = Carbon::now();
                $isCompleteQuiz->stars = $stars;
                $isCompleteQuiz->ocean_id = $request->ocean_id;
                $isCompleteQuiz->accuracy = $finalAccuracy;
                $isCompleteQuiz->time = $request->time;
                $isCompleteQuiz->spend_coins = $findStage->coin_cost;
                $isCompleteQuiz->stage_id = $findStage->id;
                return $this->responseService->errorResponse($isCompleteQuiz, 200, "Accuracy below 80%", $request);
            }

            $completeQuiz = UserAchievement::with("stage")->find($isCompleteQuiz->id);

            return $this->responseService->successResponse($completeQuiz, "Quiz completed successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function isCompleteLesson($request)
    {
        try {

            $findLesson = Lesson::where(["ocean_id" => $request->ocean_id, "id" => $request->lesson_id, "stage_id" => $request->stage_id])->first();

            $accuracy = $this->calculateAccuracy(Auth::user()->id, $request->stage_id, $request->ocean_id, $request->lesson_id);
            $finalAccuracy = number_format($accuracy, 2);

            $findUserLesson = UserLesson::where("lesson_id", $findLesson->id)
                ->where("user_id", Auth::user()->id)
                ->where("ocean_id", $request->ocean_id)
                ->where("stage_id", $request->stage_id)
                ->first();

            if ($finalAccuracy < 80) {
                UserQuestionAnswer::where("lesson_id", $findLesson->id)
                    ->where("user_id", Auth::user()->id)
                    ->where("source_id", $request->ocean_id)
                    ->where("stage_id", $request->stage_id)
                    ->where("type", "ocean")
                    ->delete();
            }

            if (!empty($findUserLesson)) {
                $findUserLesson->status = "completed";
                $findUserLesson->accuracy = $finalAccuracy;
                $findUserLesson->save();

                $this->achievementService->checkAndUnlockBadges(Auth::user());

                $completeQuiz = $findUserLesson::with("ocean", "stage")->find($findLesson->id);

                return $this->responseService->successResponse($completeQuiz, "Complete Quiz Successfully");
            }

            $isCompleteLesson = new UserLesson;
            $isCompleteLesson->user_id = Auth::user()->id;
            $isCompleteLesson->ocean_id = $request->ocean_id;
            $isCompleteLesson->lesson_id = $findLesson->id;
            $isCompleteLesson->accuracy = $finalAccuracy;
            $isCompleteLesson->stage_id = $findLesson->stage_id;
            $isCompleteLesson->status = "completed";
            $isCompleteLesson->save();

            $completeQuiz = $isCompleteLesson::with("ocean", "stage")->find($isCompleteLesson->id);

            return $this->responseService->successResponse($completeQuiz, "Complete Quiz Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function userSelectedOption($request)
    {

        try {

            $userSelectedOption = UserSelectedOption::where("user_id", Auth::user()->id)
                ->first();

            if (empty($userSelectedOption)) {
                $userSelectedOption = new UserSelectedOption;
            }

            $userSelectedOption->user_id = Auth::user()->id;
            $userSelectedOption->source_id = $request->ocean_id;
            $userSelectedOption->type = "ocean";
            $userSelectedOption->save();

            $selectionOption = UserSelectedOption::with("user", "ocean")->where("user_id", Auth::user()->id)->first();

            return $this->responseService->successResponse($selectionOption, "User Select Option Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function userOcean($request)
    {
        try {

            UserOcean::where("user_id", Auth::user()->id)->delete();

            foreach ($request->ocean_id as $value) {
                $userOcean = Ocean::where("id", $value)->first();
                $createOcean = new UserOcean;
                $createOcean->user_id = Auth::user()->id;
                $createOcean->ocean_id = $value;
                $createOcean->save();
            }

            return $this->responseService->successResponse($userOcean, "Add User Ocean Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function showUserOceans($request)
    {
        try {

            $showUserOceans = Ocean::with([
                'userSelectedOption',
            ])
                ->paginate(12);

            return $this->responseService->successResponse($showUserOceans, "Ocean Show Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function singleOcean($request)
    {
        try {

            $addSingleOcean = Ocean::with(["userSelectedOcean" => function ($q) {
                $q->where("user_id", Auth::user()->id);
            }])->first();

            if (!empty($addSingleOcean)) {
                return $this->responseService->successResponse($addSingleOcean, "User Ocean Show Successfully");
            }

            $defaultOcean = Ocean::with(["userSelectedOcean"])->first();

            return $this->responseService->successResponse($defaultOcean, "User Ocean Show Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function startQuizDeductCoins($request)
    {
        try {

            $user = Auth::user();

            // $lesson = UserLesson::where("stage_id", $request->stage_id)
            //     ->where("user_id", $user->id)
            //     ->where("ocean_id", $request->ocean_id)
            //     ->first();

            // if (empty($lesson)) {
            //     $addLesson = new UserLesson;
            //     $addLesson->stage_id = $request->stage_id;
            //     $addLesson->user_id = $user->id;
            //     $addLesson->ocean_id = $request->ocean_id;
            //     $addLesson->ocean_id = $request->ocean_id;
            //     $addLesson->save();
            // }


            $findStage = Stage::where("id", $request->stage_id)->where("ocean_id", $request->ocean_id)->first();

            // if (empty($lesson)) {
                $newTotalCoins = $user->total_coins - $findStage->coin_cost;

                if ($user->total_coins <= 0) {
                    return $this->responseService->errorResponse(null, 422, "Your coin balance is 0.00, you have not used any coins", $request);
                }

                $user->total_coins = $newTotalCoins;

                UserCoin::create([
                    "user_id" => Auth::user()->id,
                    "coin" => $findStage->coin_cost,
                    "type" => "spend_coins",
                ]);

                UserPackage::updateOrCreate([
                    'user_id'    => Auth::user()->id,
                    'amount'     => $findStage->coin_cost,
                    'date' => now()->format("Y-m-d"),
                    'time' => now()->format("H:i:s"),
                    'coin_type' => 'debit',
                    'transaction_type' => 'used_coins',
                ]);

                $user->save();
            // }

            return $this->responseService->successResponse($user, "Coin Deducted Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function getCoins($request)
    {
        try {

            $user = Auth::user()->total_coins;
            $data["total_coins"] = $user;

            return $this->responseService->successResponse($data, "Show Coins Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }

    public function lessons($request)
    {
        try {

            $lessons = Lesson::with([
                'ocean',
            ])
                ->where([
                    'stage_id' => $request->stage_id,
                    'ocean_id' => $request->ocean_id
                ])
                ->get();

            $lessons = $lessons->map(function ($lesson) use ($request) {

                $stageAccuracy = $lesson->userMiniQuiz ?? null;

                if (!empty($stageAccuracy->accuracy) >= 80) {

                    UserLesson::where([
                        'stage_id' => $request->stage_id,
                        'ocean_id' => $request->ocean_id,
                        "user_id" => Auth::user()->id
                    ])->delete();

                    // $stageAccuracy->delete();
                    $lesson->userStageQuestionAnswers()->delete();
                }

                $lesson['questions'] = $lesson->questions()
                    ->where([
                        'ocean_id' => $request->ocean_id,
                        'stage_id' => $request->stage_id
                    ])
                    ->limit($lesson->total_questions ?? 2)
                    ->inRandomOrder()
                    ->get();

                $lesson['questions']->load('answers');

                $findLessonAccuracy = $lesson->isLessonComplete()
                    ->where("ocean_id", $request->ocean_id)
                    ->where('user_id', Auth::user()->id)
                    ->where('stage_id', $request->stage_id)
                    ->where('status', "completed")
                    ->first();

                if ($findLessonAccuracy) {
                    $accuracy = $findLessonAccuracy->accuracy;
                } else {
                    $accuracy = null;
                }

                if ($accuracy >= 80) {
                    $lesson['is_lesson_complete'] = $lesson->isLessonComplete
                        ->where("ocean_id", $request->ocean_id)
                        ->where('user_id', Auth::user()->id)
                        ->where('stage_id', $request->stage_id);
                } else {
                    $lesson['is_lesson_complete'] = null;
                }

                // $answeredQuestionsCount = $lesson->isLessonComplete()
                //     ->where('user_id', Auth::user()->id)
                //     ->where('stage_id', $request->stage_id)
                //     ->count();

                // $totalQuestions = $lesson['questions']->count();

                // $lesson['is_lesson_complete'] = $answeredQuestionsCount >= $totalQuestions ? $lesson->isLessonComplete : null;

                return $lesson;
            });

            return $this->responseService->successResponse($lessons, "Show Lessons Successfully");
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "An error occurred", $request);
        }
    }
}
