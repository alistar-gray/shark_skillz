<?php

namespace Database\Seeders;

use App\Models\Question;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class QuestionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $questions = [


            // User Profile
            [
                "question" => "Which topic do you want to learn more about?",
                "qst_no"   => 1,
                "type"     => "user_profile",
            ],
            [
                "question" => "Where did you hear about us?",
                "qst_no"   => 2,
                "type"     => "user_profile",
            ],
            [
                "question" => "What do you want to gain from your SharkSkillz experience?",
                "qst_no"   => 3,
                "type"     => "user_profile",
            ],

        ];


        // $newQuestions = [];

        // for ($oceanId = 1; $oceanId <= 8; $oceanId++) {
        //     $startStageId = ($oceanId - 1) * 7 + 1;
        //     for ($stageId = $startStageId; $stageId < $startStageId + 7; $stageId++) {
        //         for ($lessonId = 1; $lessonId <= 192; $lessonId++) {
        //             $lessonQuestions = [];

        //             if ($lessonId === 1) {
        //                 $lessonQuestions = [
        //                     [
        //                         "question" => "What are some common behaviors that indicate someone is actively listening?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "Why is it important to avoid interrupting the speaker during a conversation?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How can body language be used to show that you are actively listening?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What verbal acknowledgments can you use to show that you are engaged in the conversation?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What are some strategies for speaking clearly and concisely?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "Why is it important to tailor your language to your audience when communicating?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How can avoiding jargon improve the clarity of your message?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What verbal acknowledgments can you use to show that you are engaged in the conversation?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                 ];
        //             } elseif ($lessonId === 2) {
        //                 $lessonQuestions = [
        //                     [
        //                         "question" => "What criteria can you use to determine the importance and urgency of a task?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How does the Eisenhower Matrix help in prioritizing tasks?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "Can you provide an example of a task that is important but not urgent, and explain how you would handle it?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What are the benefits of creating a daily or weekly schedule?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How can digital calendars or planners aid in managing your time effectively?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What strategies can you use to ensure you stick to your allocated time blocks for tasks?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How does breaking larger tasks into smaller parts help in avoiding procrastination?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What are some short-term goals you can set to keep yourself motivated during a lengthy project?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                 ];
        //             } elseif ($lessonId === 3) {
        //                 $lessonQuestions = [
        //                     [
        //                         "question" => "What steps can you take to track your income and expenses effectively?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How should you allocate funds in your budget for essential needs, savings, and discretionary spending?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What strategies can help you stick to your budget and avoid overspending?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "Why is it important to set aside a portion of your income for savings?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What are the key differences between stocks, bonds, and mutual funds?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "How can understanding the risks and returns of different investment options help you make better financial decisions?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What factors should you consider when taking on loans or credit?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                     [
        //                         "question" => "What are some effective strategies for paying off debts quickly to minimize high-interest payments?",
        //                         "stage_id" => $stageId,
        //                         "ocean_id" => $oceanId,
        //                         "lesson_id" => $lessonId,
        //                     ],
        //                 ];
        //             }

        //             $newQuestions = array_merge($newQuestions, $lessonQuestions);
        //         }
        //     }
        // }

        // $batchSize = 8;
        // $lessonId = 0;

        // foreach ($newQuestions as $index => $question) {
        //     $newLessonId = $lessonId + ceil(($index + 1) / $batchSize);
        
        //     if ($question['lesson_id'] !== $newLessonId) {
        //         $newQuestions[$index]['lesson_id'] = $newLessonId;
        //     }
        // }

        // $questions = array_merge($questions, $newQuestions);

        collect($questions)->map(function ($item) {
            return Question::create($item);
        });
    }
}
