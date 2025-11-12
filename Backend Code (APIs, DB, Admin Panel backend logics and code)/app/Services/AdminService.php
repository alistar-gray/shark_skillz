<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{
    Badge,
    Challenge,
    Leaderboard,
    Lesson,
    MiniQuiz,
    Ocean,
    Quest,
    Question,
    QuestionAnswer,
    Stage,
    User,
};
use Exception;
use Illuminate\Support\Facades\Validator;

class AdminService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService)
    {
        $this->responseService = $responseService;
    }

    public function addOcean($request)
    {
        try {

            $addOcean = new Ocean;
            $addOcean->name = $request->name;
            $addOcean->level = $request->level;

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $addOcean->image = $imageName;
            }

            $addOcean->save();

            return $this->responseService->successResponse($addOcean, 'Add Ocean Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateOcean($request)
    {
        try {

            $updateOcean = Ocean::find($request->ocean_id);
            $updateOcean->name = $request->name;
            $updateOcean->level = $request->level;

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $updateOcean->image = $imageName;
            }

            $updateOcean->save();

            return $this->responseService->successResponse($updateOcean, 'Update Ocean Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listOceans($request)
    {
        try {

            $listOceans = Ocean::latest()->paginate(10);

            return $this->responseService->successResponse($listOceans, 'Oceans Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function oceansWithoutPagination($request)
    {
        try {

            $listOceans = Ocean::latest()->get();

            return $this->responseService->successResponse($listOceans, 'Oceans Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function stagesWithoutPagination($request)
    {
        try {

            $stagesWithoutPagination = Stage::where("ocean_id", $request->ocean_id)->latest()->get();

            return $this->responseService->successResponse($stagesWithoutPagination, 'Stages Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questsWithoutPagination($request)
    {
        try {

            $stagesWithoutPagination = Quest::where("ocean_id", $request->ocean_id)->latest()->get();

            return $this->responseService->successResponse($stagesWithoutPagination, 'Stages Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function challengesWithoutPagination($request)
    {
        try {

            $stagesWithoutPagination = Challenge::where("ocean_id", $request->ocean_id)->latest()->get();

            return $this->responseService->successResponse($stagesWithoutPagination, 'Stages Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function lessonsWithoutPagination($request)
    {
        try {

            $lessonsWithoutPagination = Lesson::where("stage_id", $request->stage_id)
                ->where("ocean_id", $request->ocean_id)
                ->latest()
                ->get();

            return $this->responseService->successResponse($lessonsWithoutPagination, 'Lessons Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function oceanDetailById($request)
    {
        try {

            $oceanDetailById = Ocean::where("id", $request->ocean_id)
                ->first();

            return $this->responseService->successResponse($oceanDetailById, 'Ocean Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function stageDetailById($request)
    {
        try {

            $stageDetailById = Stage::where("id", $request->stage_id)
                ->first();

            return $this->responseService->successResponse($stageDetailById, 'Stage Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function lessonDetailById($request)
    {
        try {

            $lessonDetailById = Lesson::with("ocean", "stage")->where("id", $request->lesson_id)
                ->first();

            return $this->responseService->successResponse($lessonDetailById, 'Lesson Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function challengeDetailById($request)
    {
        try {

            $challengeDetailById = Challenge::where("id", $request->challenge_id)
                ->first();

            return $this->responseService->successResponse($challengeDetailById, 'Challenge Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questDetailById($request)
    {
        try {

            $questDetailById = Quest::where("id", $request->quest_id)
                ->first();

            return $this->responseService->successResponse($questDetailById, 'Quest Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteOcean($request)
    {
        try {

            $deleteOcean = Ocean::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteOcean, 'Delete Ocean Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addStage($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $addStage = new Stage;
            $addStage->name = $request->name;
            $addStage->coin_cost = $request->coin_cost;
            $addStage->description = $request->description;
            $addStage->time = $request->time;
            $addStage->save();

            if (!empty($ocean)) {
                $ocean->userOcean()->save($addStage);
            }

            return $this->responseService->successResponse($addStage, 'Add Stage Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateStage($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $updateStage = Stage::find($request->stage_id);
            $updateStage->name = $request->name;
            $updateStage->coin_cost = $request->coin_cost;
            $updateStage->description = $request->description;
            $updateStage->time = $request->time;
            $updateStage->save();

            if (!empty($ocean)) {
                $ocean->userOcean()->save($updateStage);
            }

            return $this->responseService->successResponse($updateStage, 'Update Stage Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listStages($request)
    {
        try {

            if ($request->has('ocean_id')) {
                $listStages = Stage::where("ocean_id", $request->ocean_id)->with("ocean")->latest()->paginate(10);
            } else {
                $listStages = Stage::with("ocean")->latest()->paginate(10);
            }

            return $this->responseService->successResponse($listStages, 'Stages Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteStage($request)
    {
        try {

            $deleteStage = Stage::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteStage, 'Delete Stage Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addLesson($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $stage = Stage::where("id", $request->stage_id)->where("ocean_id", $request->ocean_id)->first();

            if (empty($stage)) {
                return $this->responseService->errorResponse(null, 422, "stage not found", $request);
            }

            $addLesson = new Lesson;
            $addLesson->name = $request->name;
            $addLesson->ocean_id = $request->ocean_id;
            $addLesson->stage_id = $request->stage_id;
            $addLesson->total_questions = $request->total_questions;
            $addLesson->description = $request->description;

            if ($request->hasFile("lesson_audio")) {
                $questionAudioPath = $request->file("lesson_audio")->store('audio/lessons', 'public');
                $addLesson->lesson_audio = $questionAudioPath;
            }

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $addLesson->image = $imageName;
            }

            $addLesson->save();

            return $this->responseService->successResponse($addLesson, 'Add Lesson Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateLesson($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $stage = Stage::where("id", $request->stage_id)->where("ocean_id", $request->ocean_id)->first();

            if (empty($stage)) {
                return $this->responseService->errorResponse(null, 422, "stage not found", $request);
            }

            $updateLesson = Lesson::find($request->lesson_id);
            $updateLesson->name = $request->name;
            $updateLesson->ocean_id = $request->ocean_id;
            $updateLesson->stage_id = $request->stage_id;
            $updateLesson->total_questions = $request->total_questions;
            $updateLesson->description = $request->description;

            if ($request->hasFile("lesson_audio")) {
                $questionAudioPath = $request->file("lesson_audio")->store('audio/lessons', 'public');
                $updateLesson->lesson_audio = $questionAudioPath;
            }

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $updateLesson->image = $imageName;
            }

            $updateLesson->save();

            return $this->responseService->successResponse($updateLesson, 'Update Stage Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listLessons($request)
    {
        try {

            if ($request->has('ocean_id') && $request->has('stage_id')) {
                $listLessons = Lesson::where("stage_id", $request->stage_id)
                    ->where("ocean_id", $request->ocean_id)
                    ->with("stage", "ocean")
                    ->latest()
                    ->paginate(10);
            } else {
                $listLessons = Lesson::with("stage", "ocean")
                    ->latest()
                    ->paginate(10);
            }


            return $this->responseService->successResponse($listLessons, 'Lessons Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteLesson($request)
    {
        try {

            $deleteLesson = Lesson::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteLesson, 'Delete Lesson Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addChallenge($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $addChallenge = new Challenge;
            $addChallenge->title = $request->title;
            $addChallenge->level = $request->level;
            $addChallenge->status = $request->status;
            $addChallenge->ocean_id = $request->ocean_id;
            $addChallenge->time = $request->time;
            $addChallenge->reward_price = $request->reward_price;
            $addChallenge->questions_count = $request->questions_count;
            $addChallenge->description = $request->description;
            $addChallenge->save();

            return $this->responseService->successResponse($addChallenge, 'Add Challenge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateChallenge($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $updateChallenge = Challenge::find($request->challenge_id);
            $updateChallenge->title = $request->title;
            $updateChallenge->level = $request->level;
            $updateChallenge->status = $request->status;
            $updateChallenge->ocean_id = $request->ocean_id;
            $updateChallenge->time = $request->time;
            $updateChallenge->reward_price = $request->reward_price;
            $updateChallenge->questions_count = $request->questions_count;
            $updateChallenge->description = $request->description;
            $updateChallenge->save();

            return $this->responseService->successResponse($updateChallenge, 'Update Challenge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listChallenges($request)
    {
        try {

            if ($request->has('ocean_id')) {
                $listChallenges = Challenge::with("ocean")
                    ->where("ocean_id", $request->ocean_id)
                    ->latest()
                    ->paginate(10);
            } else {
                $listChallenges = Challenge::with("ocean")
                    ->latest()
                    ->paginate(10);
            }

            return $this->responseService->successResponse($listChallenges, 'Challenges Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteChallenge($request)
    {
        try {

            $deleteChallenge = Challenge::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteChallenge, 'Delete Challenge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addQuest($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $addQuest = new Quest;
            $addQuest->title = $request->title;
            $addQuest->level = $request->level;
            $addQuest->status = $request->status;
            $addQuest->ocean_id = $request->ocean_id;
            $addQuest->time = $request->time;
            $addQuest->reward_price = $request->reward_price;
            $addQuest->questions_count = $request->questions_count;
            $addQuest->description = $request->description;
            $addQuest->save();

            return $this->responseService->successResponse($addQuest, 'Add Quest Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateQuest($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $updateQuest = Quest::find($request->quest_id);
            $updateQuest->title = $request->title;
            $updateQuest->level = $request->level;
            $updateQuest->status = $request->status;
            $updateQuest->ocean_id = $request->ocean_id;
            $updateQuest->time = $request->time;
            $updateQuest->reward_price = $request->reward_price;
            $updateQuest->questions_count = $request->questions_count;
            $updateQuest->description = $request->description;
            $updateQuest->save();

            return $this->responseService->successResponse($updateQuest, 'Update Quest Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listQuests($request)
    {
        try {
            if ($request->has('ocean_id')) {
                $listQuests = Quest::with("ocean")->where("ocean_id", $request->ocean_id)
                    ->latest()
                    ->paginate(10);
            } else {
                $listQuests = Quest::with("ocean")
                    ->latest()
                    ->paginate(10);
            }

            return $this->responseService->successResponse($listQuests, 'Quests Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteQuest($request)
    {
        try {

            $deleteQuest = Quest::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteQuest, 'Delete Quest Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listQuestions($request)
    {
        try {

            $listQuestions = Question::with("answers")
                ->where("ocean_id", $request->ocean_id)
                ->where("lesson_id", $request->lesson_id)
                ->where("stage_id", $request->stage_id)
                ->paginate(12);

            return $this->responseService->successResponse($listQuestions, 'Show Questions Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listQuestQuestions($request)
    {
        try {

            $listQuestQuestions = Question::with("answers")
                ->where("ocean_id", $request->ocean_id)
                ->where("quest_id", $request->quest_id)
                ->paginate(12);

            return $this->responseService->successResponse($listQuestQuestions, 'Show Questions Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listChallengeQuestions($request)
    {
        try {

            $listChallengeQuestions = Question::with("answers")
                ->where("ocean_id", $request->ocean_id)
                ->where("challenge_id", $request->challenge_id)
                ->paginate(12);

            return $this->responseService->successResponse($listChallengeQuestions, 'Show Questions Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function questionDetailById($request)
    {
        try {

            $questDetailById = Question::with("answers")->where("id", $request->question_id)
                ->first();

            return $this->responseService->successResponse($questDetailById, 'Question Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteQuestionAdmin($request)
    {
        try {
            $question = Question::where('id', $request->id)->first();

            if ($question) {
                $question->answers()->delete();

                $question->delete();

                return $this->responseService->successResponse(true, 'Question deleted successfully.');
            } else {
                return $this->responseService->errorResponse('Question not found.', 404, 'Question does not exist', $request);
            }
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, 'An error occurred', $request);
        }
    }

    public function listAnswers($request)
    {
        try {

            $listAnswers = QuestionAnswer::where("question_id", $request->question_id)
                ->where("ocean_id", $request->ocean_id)
                ->where("lesson_id", $request->lesson_id)
                ->where("stage_id", $request->stage_id)
                ->paginate(12);

            return $this->responseService->successResponse($listAnswers, 'Show Answers Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addAnswerAdmin($request)
    {
        try {

            $addAnswerAdmin = new QuestionAnswer;
            $addAnswerAdmin->question = $request->question;
            $addAnswerAdmin->stage_id = $request->stage_id;
            $addAnswerAdmin->ocean_id = $request->ocean_id;
            $addAnswerAdmin->lesson_id = $request->lesson_id;
            $addAnswerAdmin->save();

            return $this->responseService->successResponse($addAnswerAdmin, 'Add Answer Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateAnswerAdmin($request)
    {
        try {

            $updateAnswerAdmin = QuestionAnswer::find($request->answer_id);
            $updateAnswerAdmin->question = $request->question;
            $updateAnswerAdmin->stage_id = $request->stage_id;
            $updateAnswerAdmin->ocean_id = $request->ocean_id;
            $updateAnswerAdmin->lesson_id = $request->lesson_id;
            $updateAnswerAdmin->save();

            return $this->responseService->successResponse($updateAnswerAdmin, 'Update Answer Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteAnswerAdmin($request)
    {
        try {

            $deleteAnswerAdmin = QuestionAnswer::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteAnswerAdmin, 'Delete Answer Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function users($request)
    {
        try {

            $users = User::whereDoesnthave("roles", function ($q) {
                $q->where("name", "admin");
            })
                ->paginate(10);

            return $this->responseService->successResponse($users, 'Users Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function badges($request)
    {
        try {

            $oceanBadges = Badge::where("goal_type", "ocean")->get();
            $quizBadges = Badge::where("goal_type", "quiz")->get();
            $challengeQuestBadges = Badge::where("goal_type", "challenge_quest")->get();
            $streaksBadges = Badge::where("goal_type", "streak")->get();
            $questBadges = Badge::where("goal_type", "quest")->get();

            $data["ocean_badges"] = $oceanBadges;
            $data["quiz_badges"] = $quizBadges;
            $data["challenge_quest_badges"] = $challengeQuestBadges;
            $data["streak_badges"] = $streaksBadges;
            $data["quest_badges"] = $questBadges;

            return $this->responseService->successResponse($data, 'Badges Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addBadge($request)
    {
        try {

            $data = $request->all();

            $avatarLock = 'badges/user-default.png';
            $avatar = 'badges/user-default.png';

            if ($request->hasFile('avatar_lock')) {
                $filename = time() . '_lock.' . $request->avatar_lock->getClientOriginalExtension();
                $request->avatar_lock->move(public_path('badges/'), $filename);
                $avatarLock = 'badges/' . $filename;
            }

            if ($request->hasFile('avatar')) {
                $filename = time() . '.' . $request->avatar->getClientOriginalExtension();
                $request->avatar->move(public_path('badges/color/'), $filename);
                $avatar = 'badges/color/' . $filename;
            }

            $validator = Validator::make($request->all(), [
                'goal_name' => 'required|string',
                'goal_type' => 'required|string',
                'coins_reward' => 'required|integer',
            ]);

            if ($validator->fails()) {
                return redirect()->back()->withErrors($validator->errors())->withInput();
            }

            $achievement = Badge::create([
                'goal_name' => $data['goal_name'],
                'description' => $data['goal_description'],
                'goal_type' => $data['goal_type'],
                'number_of_stages' => $data['number_of_stages'] ?? null,
                'number_of_days' => $data['number_of_days'] ?? null,
                'number_of_quests' => $data['number_of_quests'] ?? null,
                'number_of_oceans' => $data['number_of_oceans'] ?? null,
                'number_of_challenges' => $data['number_of_challenges'] ?? null,
                'number_of_quizzes' => $data['number_of_quizzes'] ?? null,
                'required_sharkcoins' => $data['required_sharkcoins'] ?? null,
                'challenge_points' => $data['challenge_points'] ?? null,
                'coins_reward' => $data['coins_reward'],
                'source_id' => $data['source_id'] ?? null,
                'level' => $data['level'] ?? null,
                'avatar' => $avatar,
                'avatar_lock' => $avatarLock,
                'user_id' => $data['user_id'] ?? 0,
                'is_global' => $data['is_global'] ?? 1,
                'is_challenge_quest' => $data['is_challenge_quest'] ?? 0,
                'is_ocean_quest' => $data['is_ocean_quest'] ?? 0,
            ]);

            return $this->responseService->successResponse($achievement, 'Add Badge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function editBadge($request, $id)
    {
        try {

            $achievement = Badge::findOrFail($id);

            if ($request->has('goal_name')) {
                $achievement->goal_name = $request->goal_name;
            }
            if ($request->has('goal_description')) {
                $achievement->description = $request->goal_description;
            }
            if ($request->has('number_of_stages')) {
                $achievement->number_of_stages = $request->number_of_stages;
            }
            if ($request->has('number_of_days')) {
                $achievement->number_of_days = $request->number_of_days;
            }
            if ($request->has('number_of_quests')) {
                $achievement->number_of_quests = $request->number_of_quests;
            }
            if ($request->has('number_of_oceans')) {
                $achievement->number_of_oceans = $request->number_of_oceans;
            }
            if ($request->has('number_of_challenges')) {
                $achievement->number_of_challenges = $request->number_of_challenges;
            }
            if ($request->has('number_of_quizzes')) {
                $achievement->number_of_quizzes = $request->number_of_quizzes;
            }
            if ($request->has('required_sharkcoins')) {
                $achievement->required_sharkcoins = $request->required_sharkcoins;
            }
            if ($request->has('challenge_points')) {
                $achievement->challenge_points = $request->challenge_points;
            }
            if ($request->has('coins_reward')) {
                $achievement->coins_reward = $request->coins_reward;
            }
            if ($request->has('source_id')) {
                $achievement->source_id = $request->source_id;
            }
            if ($request->has('level')) {
                $achievement->level = $request->level;
            }
            if ($request->hasFile('avatar')) {
                $filename = time() . '.' . $request->avatar->getClientOriginalExtension();
                $request->avatar->move(public_path('badges/color/'), $filename);
                $achievement->avatar = 'badges/color/' . $filename;
            }
            if ($request->hasFile('avatar_lock')) {
                $filename_lock = time() . '_lock.' . $request->avatar_lock->getClientOriginalExtension();
                $request->avatar_lock->move(public_path('badges/'), $filename_lock);
                $achievement->avatar_lock = 'badges/' . $filename_lock;
            }

            $achievement->save();

            return $this->responseService->successResponse($achievement, 'Edit Badge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteBadge($request, $id)
    {
        try {

            $deleteBadge = Badge::findOrfail($id);
            $deleteBadge->delete();

            return $this->responseService->successResponse($deleteBadge, 'Edit Badge Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function adminLeaderboard($request)
    {
        try {
            $accuracyWeight = 0.7;
            $timeWeight = 0.3;
            $maxTime = 120;

            $query = Leaderboard::with("ocean", "challenge", "user")
                ->selectRaw('*, 
                ROUND(((' . $accuracyWeight . ' * (accuracy / 100)) + 
                (' . $timeWeight . ' * (1 - (time / ' . $maxTime . ')))) * 100, 2) as score');

            if ($request->ocean_id) {
                $query->where('ocean_id', $request->ocean_id);
            }

            $leaderboard = $query->orderBy('score', 'desc')->paginate(10);

            return $this->responseService->successResponse($leaderboard, 'Show Leaderboard Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public function addMiniQuiz($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $stage = Stage::where("id", $request->stage_id)->where("ocean_id", $request->ocean_id)->first();

            if (empty($stage)) {
                return $this->responseService->errorResponse(null, 422, "stage not found", $request);
            }

            $addMiniQuiz = new MiniQuiz;
            $addMiniQuiz->name = $request->name;
            $addMiniQuiz->ocean_id = $request->ocean_id;
            $addMiniQuiz->stage_id = $request->stage_id;
            $addMiniQuiz->total_questions = $request->total_questions;
            $addMiniQuiz->description = $request->description;

            if ($request->hasFile("mini_quiz_audio")) {
                $questionAudioPath = $request->file("mini_quiz_audio")->store('audio/miniquiz', 'public');
                $addMiniQuiz->mini_quiz_audio = $questionAudioPath;
            }

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $addMiniQuiz->image = $imageName;
            }

            $addMiniQuiz->save();

            return $this->responseService->successResponse($addMiniQuiz, 'Add Mini Quiz Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateMiniQuiz($request)
    {
        try {

            $ocean = Ocean::find($request->ocean_id);

            if (empty($ocean)) {
                return $this->responseService->errorResponse(null, 422, "ocean not found", $request);
            }

            $stage = Stage::where("id", $request->stage_id)->where("ocean_id", $request->ocean_id)->first();

            if (empty($stage)) {
                return $this->responseService->errorResponse(null, 422, "stage not found", $request);
            }

            $updateMiniQuiz = MiniQuiz::find($request->mini_quiz_id);
            $updateMiniQuiz->name = $request->name;
            $updateMiniQuiz->ocean_id = $request->ocean_id;
            $updateMiniQuiz->stage_id = $request->stage_id;
            $updateMiniQuiz->total_questions = $request->total_questions;
            $updateMiniQuiz->description = $request->description;

            if ($request->hasFile("mini_quiz_audio")) {
                $questionAudioPath = $request->file("mini_quiz_audio")->store('audio/miniquiz', 'public');
                $updateMiniQuiz->mini_quiz_audio = $questionAudioPath;
            }

            if ($request->hasFile("image")) {
                $imageName = "icons/" . time() . '_' . uniqid() . '.' . $request->image->extension();
                $request->image->move(public_path('icons'), $imageName);
                $updateMiniQuiz->image = $imageName;
            }

            $updateMiniQuiz->save();

            return $this->responseService->successResponse($updateMiniQuiz, 'Update Mini Quiz Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listMiniQuiz($request)
    {
        try {

            if ($request->has('ocean_id') && $request->has('stage_id')) {
                $listMiniQuiz = MiniQuiz::where("stage_id", $request->stage_id)
                    ->where("ocean_id", $request->ocean_id)
                    ->with("stage", "ocean")
                    ->latest()
                    ->paginate(10);
            } else {
                $listMiniQuiz = MiniQuiz::with("stage", "ocean")
                    ->latest()
                    ->paginate(10);
            }


            return $this->responseService->successResponse($listMiniQuiz, 'Mini Quiz Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function deleteMiniQuiz($request)
    {
        try {

            $deleteMiniQuiz = MiniQuiz::where("id", $request->id)->delete();

            return $this->responseService->successResponse($deleteMiniQuiz, 'Delete Mini Quiz Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function miniquizDetailById($request)
    {
        try {

            $miniquizDetailById = MiniQuiz::with("ocean", "stage")->where("id", $request->mini_quiz_id)
                ->first();

            return $this->responseService->successResponse($miniquizDetailById, 'Mini Quiz Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function miniquizWithoutPagination($request)
    {
        try {

            $miniquizWithoutPagination = MiniQuiz::where("stage_id", $request->stage_id)
                ->where("ocean_id", $request->ocean_id)
                ->latest()
                ->get();

            return $this->responseService->successResponse($miniquizWithoutPagination, 'Mini Quiz Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function listMiniQuizQuestions($request)
    {
        try {

            $listMiniQuizQuestions = Question::with("answers")
                ->where("ocean_id", $request->ocean_id)
                ->where("mini_quiz_id", $request->mini_quiz_id)
                ->paginate(12);

            return $this->responseService->successResponse($listMiniQuizQuestions, 'Show Questions Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addMiniQuizQuestionAdmin($request)
    {
        return $this->addQuestion($request, null, 'mini_quiz_id', $request->mini_quiz_id);
    }

    public function addQuestionAdmin($request)
    {
        return $this->addQuestion($request, null, 'lesson_id', $request->lesson_id);
    }

    public function addQuestQuestion($request)
    {
        return $this->addQuestion($request, 'quest', 'quest_id', $request->quest_id);
    }

    public function addChallengeQuestion($request)
    {
        return $this->addQuestion($request, 'challenge', 'challenge_id', $request->challenge_id);
    }

    public function updateQuestionAdmin($request)
    {
        return $this->updateQuestions($request, $request->stage_id, null);
    }

    public function updateQuestQuestionAdmin($request)
    {
        return $this->updateQuestions($request, $request->quest_id, 'quest');
    }

    public function updateChallengeQuestionAdmin($request)
    {
        return $this->updateQuestions($request, $request->challenge_id, 'challenge');
    }

    public function updateMiniQuizQuestionAdmin($request)
    {
        return $this->updateQuestions($request, $request->mini_quiz_id, null);
    }
}
