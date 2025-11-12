<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Services\AdminService;
use Illuminate\Http\Request;

class AdminController extends Controller
{
    protected $adminService;

    public function __construct(AdminService $adminService)
    {
        $this->adminService = $adminService;
    }

    public function addOcean(Request $request)
    {
        return $this->adminService->addOcean($request);
    }

    public function updateOcean(Request $request)
    {
        return $this->adminService->updateOcean($request);
    }

    public function listOceans(Request $request)
    {
        return $this->adminService->listOceans($request);
    }

    public function oceansWithoutPagination(Request $request)
    {
        return $this->adminService->oceansWithoutPagination($request);
    }

    public function lessonsWithoutPagination(Request $request)
    {
        return $this->adminService->lessonsWithoutPagination($request);
    }

    public function stagesWithoutPagination(Request $request)
    {
        return $this->adminService->stagesWithoutPagination($request);
    }

    public function questsWithoutPagination(Request $request)
    {
        return $this->adminService->questsWithoutPagination($request);
    }

    public function challengesWithoutPagination(Request $request)
    {
        return $this->adminService->challengesWithoutPagination($request);
    }

    public function oceanDetailById(Request $request)
    {
        return $this->adminService->oceanDetailById($request);
    }

    public function lessonDetailById(Request $request)
    {
        return $this->adminService->lessonDetailById($request);
    }

    public function challengeDetailById(Request $request)
    {
        return $this->adminService->challengeDetailById($request);
    }

    public function deleteOcean(Request $request)
    {
        return $this->adminService->deleteOcean($request);
    }

    public function addStage(Request $request)
    {
        return $this->adminService->addStage($request);
    }

    public function updateStage(Request $request)
    {
        return $this->adminService->updateStage($request);
    }

    public function listStages(Request $request)
    {
        return $this->adminService->listStages($request);
    }

    public function stageDetailById(Request $request)
    {
        return $this->adminService->stageDetailById($request);
    }

    public function questDetailById(Request $request)
    {
        return $this->adminService->questDetailById($request);
    }

    public function deleteStage(Request $request)
    {
        return $this->adminService->deleteStage($request);
    }

    public function addLesson(Request $request)
    {
        return $this->adminService->addLesson($request);
    }

    public function updateLesson(Request $request)
    {
        return $this->adminService->updateLesson($request);
    }

    public function listLessons(Request $request)
    {
        return $this->adminService->listLessons($request);
    }

    public function deleteLesson(Request $request)
    {
        return $this->adminService->deleteLesson($request);
    }

    public function addChallenge(Request $request)
    {
        return $this->adminService->addChallenge($request);
    }

    public function updateChallenge(Request $request)
    {
        return $this->adminService->updateChallenge($request);
    }

    public function listChallenges(Request $request)
    {
        return $this->adminService->listChallenges($request);
    }

    public function deleteChallenge(Request $request)
    {
        return $this->adminService->deleteChallenge($request);
    }

    public function addQuest(Request $request)
    {
        return $this->adminService->addQuest($request);
    }

    public function updateQuest(Request $request)
    {
        return $this->adminService->updateQuest($request);
    }

    public function listQuests(Request $request)
    {
        return $this->adminService->listQuests($request);
    }

    public function deleteQuest(Request $request)
    {
        return $this->adminService->deleteQuest($request);
    }

    public function listQuestions(Request $request)
    {
        return $this->adminService->listQuestions($request);
    }

    public function listQuestQuestions(Request $request)
    {
        return $this->adminService->listQuestQuestions($request);
    }

    public function listChallengeQuestions(Request $request)
    {
        return $this->adminService->listChallengeQuestions($request);
    }

    public function addQuestionAdmin(Request $request)
    {
        return $this->adminService->addQuestionAdmin($request);
    }

    public function addQuestQuestion(Request $request)
    {
        return $this->adminService->addQuestQuestion($request);
    }

    public function addChallengeQuestion(Request $request)
    {
        return $this->adminService->addChallengeQuestion($request);
    }

    public function updateQuestionAdmin(Request $request)
    {
        return $this->adminService->updateQuestionAdmin($request);
    }

    public function updateQuestQuestionAdmin(Request $request)
    {
        return $this->adminService->updateQuestQuestionAdmin($request);
    }

    public function updateChallengeQuestionAdmin(Request $request)
    {
        return $this->adminService->updateChallengeQuestionAdmin($request);
    }

    public function questionDetailById(Request $request)
    {
        return $this->adminService->questionDetailById($request);
    }

    public function deleteQuestionAdmin(Request $request)
    {
        return $this->adminService->deleteQuestionAdmin($request);
    }

    public function listAnswers(Request $request)
    {
        return $this->adminService->listAnswers($request);
    }

    public function addAnswerAdmin(Request $request)
    {
        return $this->adminService->addAnswerAdmin($request);
    }

    public function updateAnswerAdmin(Request $request)
    {
        return $this->adminService->updateAnswerAdmin($request);
    }

    public function deleteAnswerAdmin(Request $request)
    {
        return $this->adminService->deleteAnswerAdmin($request);
    }

    public function users(Request $request)
    {
        return $this->adminService->users($request);
    }

    public function badges(Request $request)
    {
        return $this->adminService->badges($request);
    }

    public function addBadge(Request $request)
    {
        return $this->adminService->addBadge($request);
    }

    public function editBadge(Request $request, $id)
    {
        return $this->adminService->editBadge($request, $id);
    }

    public function deleteBadge(Request $request, $id)
    {
        return $this->adminService->deleteBadge($request, $id);
    }

    public function adminLeaderboard(Request $request)
    {
        return $this->adminService->adminLeaderboard($request);
    }

    public function addMiniQuiz(Request $request)
    {
        return $this->adminService->addMiniQuiz($request);
    }

    public function updateMiniQuiz(Request $request)
    {
        return $this->adminService->updateMiniQuiz($request);
    }

    public function listMiniQuiz(Request $request)
    {
        return $this->adminService->listMiniQuiz($request);
    }

    public function deleteMiniQuiz(Request $request)
    {
        return $this->adminService->deleteMiniQuiz($request);
    }

    public function miniquizDetailById(Request $request)
    {
        return $this->adminService->miniquizDetailById($request);
    }

    public function miniquizWithoutPagination(Request $request)
    {
        return $this->adminService->miniquizWithoutPagination($request);
    }

    public function listMiniQuizQuestions(Request $request)
    {
        return $this->adminService->listMiniQuizQuestions($request);
    }

    public function addMiniQuizQuestionAdmin(Request $request)
    {
        return $this->adminService->addMiniQuizQuestionAdmin($request);
    }

    public function updateMiniQuizQuestionAdmin(Request $request)
    {
        return $this->adminService->updateMiniQuizQuestionAdmin($request);
    }
}
