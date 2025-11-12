<?php

use App\Http\Controllers\Admin\AdminController;
use App\Http\Controllers\API\{AuthController, BadgeController, ChallengeController, MiniQuizController, OceanController, PackageController, QuestController, SubscriptionController, TopicController};
use App\Services\BadgeService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});


Route::post("update-question-ids", [OceanController::class, "updateQuestionIds"]);
Route::post("update-question-answer-ids", [OceanController::class, "updateQuestionAnswersIds"]);

Route::post("contact-home-page", [AuthController::class, "contactHomePage"]);


// Login & Register Routes
Route::post('login', [AuthController::class, "login"]);
Route::post('register', [AuthController::class, "register"]);
Route::post('guest-user-register', [AuthController::class, "guestUserRegister"]);

// Send Otp
Route::post('send-password-otp', [AuthController::class, 'sendPasswordOtp']);

// Forget Password Match Otp
Route::post('match-otp', [AuthController::class, 'matchOtp']);
Route::post('reset-password', [AuthController::class, 'resetPassword']);
Route::post('verify-otp', [AuthController::class, 'verifyOtp']);


Route::post('reset-password-web', [AuthController::class, 'resetPasswordWeb']);


Route::group(['middleware' => ['auth:sanctum', 'check.account', 'throttle:1000,1']], function () {

    // Logout
    Route::post("logout", [AuthController::class, "logout"]);

    // Guest Sign Up
    Route::post("guest-sign-up", [AuthController::class, "guestSignup"]);

    // Users Count
    Route::get("user-count", [AuthController::class, "userCount"]);

    // Profile
    Route::post("update-profile/{id}", [AuthController::class, "updateProfile"]);
    Route::get("other-user-profile/{id}", [AuthController::class, "userProfile"]);
    Route::post("user-details/{id}", [AuthController::class, "userDetails"]);

    // Topic
    Route::post("add-topic", [TopicController::class, "addTopic"]);
    Route::get("topics", [TopicController::class, "topics"]);
    Route::get("user-topics", [TopicController::class, "userTopics"]);

    // Quests
    Route::get("quests", [QuestController::class, "quests"]);
    Route::get("quests-with-out-pagination", [QuestController::class, "questsWithoutPagination"]);
    Route::post("question-answers-quest", [QuestController::class, "questionAnswersQuest"]);
    Route::post("add-question-answers-quest", [QuestController::class, "addQuestionAnswersQuest"]);
    Route::post("is-complete-quest", [QuestController::class, "isCompleteQuest"]);

    // Challenge
    Route::get("challenges", [ChallengeController::class, "challenges"]);
    Route::get("challenges-with-out-pagination", [ChallengeController::class, "challengesWithoutPagination"]);
    Route::post("is-complete-challenge", [ChallengeController::class, "isCompleteChallenge"]);

    // LeaderBoard
    Route::get("leaderboard", [ChallengeController::class, "leaderboard"]);
    Route::post("leaderboard-pagination", [ChallengeController::class, "leaderboardPagination"]);

    // Subcription
    Route::get('packages', [PackageController::class, 'packages']);
    Route::get('transaction-history', [PackageController::class, 'transactionHistory']);
    Route::post('transaction-history', [PackageController::class, 'transactionHistory']);
    Route::post('buy-package', [PackageController::class, 'buyPackage']);
    Route::post('buy-web-package', [PackageController::class, 'buyPackageWeb']);
    Route::get("total-coins", [PackageController::class, "totalCoins"]);

    // Badges
    Route::get('get-badges', [BadgeController::class, 'allBadges']);
    Route::get('get-badges-without-pagination', [BadgeController::class, 'allBadgesWithOutPagination']);
    Route::get('badge-by-id/{id}', [BadgeController::class, 'badgeById']);

    // Delete Account
    Route::post("delete-account/{id}", [AuthController::class, "deleteAccount"]);

    // Daily Login Track
    Route::post("daily-login-track", [AuthController::class, "dailyLoginTrack"]);

    // Mini Quiz
    Route::post("mini-quiz", [MiniQuizController::class, "miniQuiz"]);
    Route::post("question-answers-mini-quiz", [MiniQuizController::class, "questionAnswersMiniQuiz"]);
    Route::post("add-question-answers-mini-quiz", [MiniQuizController::class, "addQuestionAnswersMiniQuiz"]);
    Route::post("is-complete-mini-quiz", [MiniQuizController::class, "isCompleteMiniQuiz"]);

    // User Cards
    Route::post("add-card", [PackageController::class, "addCard"]);
    Route::post('delete-card', [PackageController::class, 'deleteCard']);
    Route::get('cards', [PackageController::class, 'listCards']);
    Route::post('update-default-card', [PackageController::class, 'updateDefaultCard']);


    // Admin Dashboard

    // Ocean
    Route::post("add-ocean", [AdminController::class, "addOcean"]);
    Route::post("list-oceans", [AdminController::class, "listOceans"]);
    Route::get("oceans-without-pagination", [AdminController::class, "oceansWithoutPagination"]);
    Route::post("delete-ocean", [AdminController::class, "deleteOcean"]);
    Route::post("update-ocean", [AdminController::class, "updateOcean"]);
    Route::post("ocean-detail-by-id", [AdminController::class, "oceanDetailById"]);

    // Stages
    Route::post("add-stage", [AdminController::class, "addStage"]);
    Route::post("list-stages", [AdminController::class, "listStages"]);
    Route::post("delete-stage", [AdminController::class, "deleteStage"]);
    Route::post("update-stage", [AdminController::class, "updateStage"]);
    Route::get("stages-without-pagination", [AdminController::class, "stagesWithoutPagination"]);
    Route::post("stage-detail-by-id", [AdminController::class, "stageDetailById"]);


    // Lessons
    Route::post("add-lesson", [AdminController::class, "addLesson"]);
    Route::post("list-lessons", [AdminController::class, "listLessons"]);
    Route::post("delete-lesson", [AdminController::class, "deleteLesson"]);
    Route::post("update-lesson", [AdminController::class, "updateLesson"]);
    Route::get("lessons-without-pagination", [AdminController::class, "lessonsWithoutPagination"]);
    Route::get("lesson-detail-by-id", [AdminController::class, "lessonDetailById"]);
    Route::post("lesson-detail-by-id", [AdminController::class, "lessonDetailById"]);

    // Challenge
    Route::post("add-challenge", [AdminController::class, "addChallenge"]);
    Route::post("list-challenges", [AdminController::class, "listChallenges"]);
    Route::post("delete-challenge", [AdminController::class, "deleteChallenge"]);
    Route::post("update-challenge", [AdminController::class, "updateChallenge"]);
    Route::get("challenge-detail-by-id", [AdminController::class, "challengeDetailById"]);
    Route::post("challenge-detail-by-id", [AdminController::class, "challengeDetailById"]);
    Route::get("challenges-without-pagination", [AdminController::class, "challengesWithoutPagination"]);

    // Questions
    Route::post("list-questions", [AdminController::class, "listQuestions"]);
    Route::post("list-quest-questions", [AdminController::class, "listQuestQuestions"]);
    Route::post("list-challenge-questions", [AdminController::class, "listChallengeQuestions"]);
    Route::post("add-question-admin", [AdminController::class, "addQuestionAdmin"]);
    Route::post("update-question-admin", [AdminController::class, "updateQuestionAdmin"]);
    Route::post("delete-question-admin", [AdminController::class, "deleteQuestionAdmin"]);
    Route::get("question-detail-by-id", [AdminController::class, "questionDetailById"]);
    Route::post("add-quest-question", [AdminController::class, "addQuestQuestion"]);
    Route::post("add-challenge-question", [AdminController::class, "addChallengeQuestion"]);
    Route::post("update-quest-question-admin", [AdminController::class, "updateQuestQuestionAdmin"]);
    Route::post("update-challenge-question-admin", [AdminController::class, "updateChallengeQuestionAdmin"]);

    // Answers
    Route::post("list-answers", [AdminController::class, "listAnswers"]);
    Route::post("add-answers-admin", [AdminController::class, "addAnswersAdmin"]);
    Route::post("update-answers-admin", [AdminController::class, "updateAnswersAdmin"]);
    Route::post("delete-answers-admin", [AdminController::class, "deleteAnswerAdmin"]);

    // Badges
    Route::get("badges", [AdminController::class, "badges"]);
    Route::post("add-badge", [AdminController::class, "addBadge"]);
    Route::post("edit-badge/{id}", [AdminController::class, "editBadge"]);
    Route::get("delete-badge/{id}", [AdminController::class, "deleteBadge"]);

    // Users
    Route::post("users", [AdminController::class, "users"]);
    Route::get("admin-leaderboard", [AdminController::class, "adminLeaderboard"]);
});
