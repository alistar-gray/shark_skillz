<?php

namespace App\Http\Traits;

use App\Models\Gallery;
use App\Models\Lesson;
use App\Models\MiniQuiz;
use App\Models\Question;
use App\Models\QuestionAnswer;
use App\Models\UserQuestionAnswer;
use Exception;
use FFMpeg\Coordinate\TimeCode;
use FFMpeg\FFMpeg;
use Illuminate\Support\Facades\{Auth, Storage};
use Stripe\Customer;
use Stripe\Exception\ApiErrorException;
use Stripe\PaymentMethod;
use Stripe\Stripe;

trait HelperFunction
{
    static $currency = 'usd';

    public function uploadFiles($modal, $mediaFor, $mediaType, array $fileArray)
    {
        foreach ($fileArray as $item) {

            $filename = time() . '_' . uniqid() . '.' . $item->getClientOriginalExtension();

            $item->move(public_path('images/'), $filename);

            $modal->profilePicture()->create([
                'media_for' => $mediaFor,
                'media_path' => 'images/' . $filename,
                'media_type' => $mediaType,
            ]);
        }
    }

    public function singleUploadFile($modal, $mediaFor, $mediaType, $fileArray)
    {
        $filename = time() . '_' . uniqid() . '.' . $fileArray->getClientOriginalExtension();

        $fileArray->move(public_path('images/'), $filename);

        $modal->profilePicture()->create([
            'media_for' => $mediaFor,
            'media_path' => 'images/' . $filename,
            'media_type' => $mediaType,
        ]);
    }

    public function uploadEventFiles($modal, $mediaFor, $mediaType, array $fileArray)
    {
        foreach ($fileArray as $item) {

            $filename = time() . '_' . uniqid() . '.' . $item->getClientOriginalExtension();

            $mimeType = $item->getClientMimeType();
            $fileType = explode('/', $mimeType)[0];

            if ($fileType == 'video' || $mimeType == 'application/octet-stream') {

                $item->move(public_path('uploads/videos/'), $filename);

                $fileVideo = $this->createThumbnail(public_path('uploads/videos/') . $filename);
                $modal->profilePicture()->create([
                    'media_for' => "event_videos",
                    'media_path' => 'uploads/videos/' . $filename,
                    'media_type' => "video",
                    'thumbnail' => $fileVideo,
                ]);
            } else {

                $item->move(public_path('images/'), $filename);

                $modal->profilePicture()->create([
                    'media_for' => $mediaFor,
                    'media_path' => 'images/' . $filename,
                    'media_type' => $mediaType,
                ]);
            }
        }
    }

    public function createThumbnail($videoPath)
    {
        $filename = rand(1000, 9999) . time() . '.png';
        $thumbnailPath = public_path('uploads/thumbnails/') . $filename;

        $ffmpeg = FFMpeg::create();
        $video = $ffmpeg->open($videoPath);

        $video->frame(TimeCode::fromSeconds(2))->save($thumbnailPath);

        return 'uploads/thumbnails/' . $filename;
    }

    public function updateUploadFiles($modal, $mediaFor, $mediaType, array $fileArray, $request)
    {
        $existingProfilePictures = Gallery::whereIn("id", $request)
            ->where("media_for", "venue_images")
            ->get();

        foreach ($existingProfilePictures as $existingProfilePicture) {
            Storage::delete($existingProfilePicture->media_path);
            $existingProfilePicture->delete();
        }

        $modal->profilePicture()->truncate();

        foreach ($fileArray as $item) {
            $filename = time() . '_' . uniqid() . '.' . $item->getClientOriginalExtension();
            $item->move(public_path('images/'), $filename);

            $modal->profilePicture()->create([
                'media_for' => $mediaFor,
                'media_path' => 'images/' . $filename,
                'media_type' => $mediaType,
            ]);
        }
    }

    public function updateProfilePicture($modal, $mediaFor, $mediaType, array $fileArray)
    {
        foreach ($fileArray as $item) {

            $filename = time() . '_' . uniqid() . '.' . $item->getClientOriginalExtension();
            $item->move(public_path('images/'), $filename);
            $modal->profilePicture()->update([
                'media_for' => $mediaFor,
                'media_path' => 'images/' . $filename,
                'media_type' => $mediaType,
            ]);
        }
    }

    public function singleUpdateProfilePicture($modal, $mediaFor, $mediaType, $fileArray)
    {
        $filename = time() . '_' . uniqid() . '.' . $fileArray->getClientOriginalExtension();

        $fileArray->move(public_path('images/'), $filename);

        $media = $modal->profilePicture();

        $media->updateOrCreate(
            ['media_for' => $mediaFor],
            [
                'media_path' => 'images/' . $filename,
                'media_type' => $mediaType
            ]
        );
    }

    public function calculateAccuracy($userId, $stageId, $sourceId, $lessonId)
    {
        $answers = UserQuestionAnswer::where("user_id", $userId)
            ->where("stage_id", $stageId)
            ->where("source_id", $sourceId)
            ->where("lesson_id", $lessonId)
            ->where("type", "ocean")
            ->get();

        $totalAnswers = $answers->count();

        $correctAnswers = $answers->where("is_correct", 1)->count();

        if ($totalAnswers > 0) {
            $accuracy = ($correctAnswers / $totalAnswers) * 100;
        } else {
            $accuracy = 0;
        }

        return $accuracy;
    }

    public function calculateQuestAccuracy($userId, $sourceId, $questId)
    {
        $answers = UserQuestionAnswer::where("user_id", $userId)
            ->where("source_id", $sourceId)
            ->where("quest_id", $questId)
            ->where("type", "quest")
            ->get();

        $totalAnswers = $answers->count();

        $correctAnswers = $answers->where("is_correct", 1)->count();

        if ($totalAnswers > 0) {
            $accuracy = ($correctAnswers / $totalAnswers) * 100;
        } else {
            $accuracy = 0;
        }

        return $accuracy;
    }

    public function calculateMiniQuizAccuracy($userId, $sourceId, $questId, $stageId)
    {
        $answers = UserQuestionAnswer::where("user_id", $userId)
            ->where("source_id", $sourceId)
            ->where("mini_quiz_id", $questId)
            ->where("stage_id", $stageId)
            ->where("type", "miniquiz")
            ->get();

        $totalAnswers = $answers->count();

        $correctAnswers = $answers->where("is_correct", 1)->count();

        if ($totalAnswers > 0) {
            $accuracy = ($correctAnswers / $totalAnswers) * 100;
        } else {
            $accuracy = 0;
        }

        return $accuracy;
    }

    public function calculateChallengeAccuracy($userId, $sourceId, $challengeId)
    {
        $answers = UserQuestionAnswer::where("user_id", $userId)
            ->where("challenge_id", $challengeId)
            ->where("source_id", $sourceId)
            ->where("type", "challenge")
            ->get();

        $totalAnswers = $answers->count();

        $correctAnswers = $answers->where("is_correct", 1)->count();

        if ($totalAnswers > 0) {
            $accuracy = ($correctAnswers / $totalAnswers) * 100;
        } else {
            $accuracy = 0;
        }

        return $accuracy;
    }

    public function calculateStars($stageId, $oceanId)
    {
        $findLessons = Lesson::with([
            "isLessonComplete" => function ($q) use ($stageId) {
                $q->where("user_id", Auth::user()->id)
                    ->where("stage_id", $stageId);
            },
        ])
            ->where("stage_id", $stageId)
            ->where("ocean_id", $oceanId)
            ->get();

        $completedLessons = $findLessons->filter(function ($lesson) {
            return !is_null($lesson->isLessonComplete);
        })->count();

        $stars = $completedLessons;

        return $stars;
    }

    public function calculateMiniQuizStars($stageId, $sourceId, $userId, $questId)
    {
        $answers = UserQuestionAnswer::where("user_id", $userId)
            ->where("source_id", $sourceId)
            ->where("mini_quiz_id", $questId)
            ->where("stage_id", $stageId)
            ->where("type", "miniquiz")
            ->where("is_correct", 1)
            ->get();

        $correctAnswers = $answers->where("is_correct", 1)->count();

        $stars = $correctAnswers;

        return $stars;
    }

    public function addQuestion($request, $type, $identifierField, $identifierValue)
    {
        try {
            $request->validate([
                'ocean_id' => 'required|exists:oceans,id',
                'questions' => 'required|array',
                'questions.*.question' => 'required|string',
                'questions.*.question_audio' => 'nullable|max:10240',
                'questions.*.answers' => 'required|array',
                'questions.*.answers.*.answer' => 'required|string',
                'questions.*.answers.*.is_correct' => 'required|boolean',
                'questions.*.answers.*.answer_audio' => 'nullable|max:10240'
            ]);

            foreach ($request->questions as $questionIndex => $questionData) {
                $question = new Question;
                $question->question = $questionData['question'];
                $question->{$identifierField} = $identifierValue;
                $question->ocean_id = $request->ocean_id;
                $question->stage_id = $request->stage_id ?? null;
                $question->type = $type;

                if ($request->hasFile("questions.{$questionIndex}.question_audio")) {
                    $questionAudioPath = $request->file("questions.{$questionIndex}.question_audio")->store('audio/questions', 'public');
                    $question->question_audio = $questionAudioPath;
                }

                $question->save();

                foreach ($questionData['answers'] as $answerIndex => $answerData) {
                    $answerModel = new QuestionAnswer;
                    $answerModel->answer = $answerData['answer'];
                    $answerModel->question_id = $question->id;
                    $answerModel->is_correct = $answerData['is_correct'];
                    $answerModel->{$identifierField} = $identifierValue;
                    $answerModel->ocean_id = $request->ocean_id;
                    $answerModel->stage_id = $request->stage_id;

                    if ($request->hasFile("questions.{$questionIndex}.answers.{$answerIndex}.answer_audio")) {
                        $answerAudioPath = $request->file("questions.{$questionIndex}.answers.{$answerIndex}.answer_audio")->store('audio/answers', 'public');
                        $answerModel->answer_audio = $answerAudioPath;
                    }

                    $answerModel->save();
                }
            }

            return $this->responseService->successResponse($question, 'Add Question Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public function updateQuestions($request, $contextId, $contextType)
    {
        try {

            $request->validate([
                'ocean_id' => 'required|exists:oceans,id',
                'questions' => 'required|array',
                'questions.*.question_id' => 'required|exists:questions,id',
                'questions.*.question' => 'required|string',
                'questions.*.question_audio' => 'nullable|max:10240',
                'questions.*.answers' => 'required|array',
                'questions.*.answers.*.answer_id' => 'required|exists:question_answers,id',
                'questions.*.answers.*.answer' => 'required|string',
                'questions.*.answers.*.is_correct' => 'required|boolean',
                'questions.*.answers.*.answer_audio' => 'nullable|max:10240'
            ]);

            foreach ($request->questions as $questionIndex => $questionData) {
                $question = Question::find($questionData['question_id']);

                if (!$question) {
                    return $this->responseService->errorResponse(null, 422, "Question Not Found", $request);
                }

                $question->question = $questionData['question'];
                $question->ocean_id = $request->ocean_id;

                if ($contextType === 'quest') {
                    $question->quest_id = $contextId;
                } elseif ($contextType === 'challenge') {
                    $question->challenge_id = $contextId;
                }

                if ($request->hasFile("questions.{$questionIndex}.question_audio")) {
                    $questionAudioPath = $request->file("questions.{$questionIndex}.question_audio")->store('audio/questions', 'public');
                    $question->question_audio = $questionAudioPath;
                }

                $question->save();

                foreach ($questionData['answers'] as $answerIndex => $answerData) {
                    $answerModel = QuestionAnswer::find($answerData['answer_id']);
                    if (!$answerModel) {
                        return $this->responseService->errorResponse(null, 422, "Answer Not Found", $request);
                    }

                    $answerModel->answer = $answerData['answer'];
                    $answerModel->is_correct = $answerData['is_correct'];
                    $answerModel->ocean_id = $question->ocean_id;

                    if ($contextType === 'quest') {
                        $answerModel->quest_id = $question->quest_id;
                    } elseif ($contextType === 'challenge') {
                        $answerModel->challenge_id = $question->challenge_id;
                    } elseif ($contextType === 'mini_quiz') {
                        $answerModel->mini_quiz_id = $question->mini_quiz_id;
                    }

                    if ($request->hasFile("questions.{$questionIndex}.answers.{$answerIndex}.answer_audio")) {
                        $answerAudioPath = $request->file("questions.{$questionIndex}.answers.{$answerIndex}.answer_audio")->store('audio/answers', 'public');
                        $answerModel->answer_audio = $answerAudioPath;
                    }

                    $answerModel->save();
                }
            }

            return $this->responseService->successResponse($question, 'Update Question Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public static function createStripeCustomer($user)
    {
        Stripe::setApiKey(env('STRIPE_SECRET_KEY'));

        try {
            $stripeCustomer = Customer::create([
                'email' => $user->email,
                'name' => $user->name,
                'description' => 'Customer for ' . $user->email,
            ]);

            return $stripeCustomer;
        } catch (\Exception $e) {
            throw new \Exception("Stripe Customer Creation Error: " . $e->getMessage());
        }
    }

    private function addCardToCustomer($stripeCustomerId, $cardDetails)
    {
        try {
            $stripe = new \Stripe\StripeClient(env("STRIPE_SECRET_KEY"));

            $paymentMethod = $stripe->paymentMethods->create([
                'type' => 'card',
                'card' => $cardDetails,
            ]);

            $stripe->paymentMethods->attach(
                $paymentMethod->id,
                ['customer' => $stripeCustomerId]
            );

            return $paymentMethod;
        } catch (\Stripe\Exception\ApiErrorException $e) {
            throw new \Exception('Error adding card: ' . $e->getMessage());
        }
    }

    public function chargeAmount($data = [])
    {
        try {
            $stripe = new \Stripe\StripeClient(env("STRIPE_SECRET_KEY"));

            $paymentIntentData = [
                'amount'      => $data['amount'] * 100,
                'currency'    => self::$currency,
                'description' => 'Package Buy Successfully',
            ];

            // Use the saved payment method or a one-time token
            if ($data['is_save'] === 'yes') {
                $paymentIntentData['customer'] = $data['customer_id'];
                $paymentIntentData['payment_method'] = $data['payment_method_id'];
                $paymentIntentData['off_session'] = true;
                $paymentIntentData['confirm'] = true;
            } else {
                $paymentIntentData['payment_method'] = $data['stipe_token'];
                $paymentIntentData['confirm'] = true;
            }

            // Create and confirm the Payment Intent
            $paymentIntent = $stripe->paymentIntents->create($paymentIntentData);

            return $paymentIntent;
        } catch (\Stripe\Exception\ApiErrorException $e) {
            // Return the error from Stripe
            return ['error' => $e->getMessage()];
        }
    }
}
