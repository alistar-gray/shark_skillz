<?php

namespace Database\Seeders;

use App\Models\QuestionAnswer;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class QuestionAnswerSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $newQuestions = [];

        $questionId = 4;
        $answersPerQuestion = 4;

        $questionAnswers = [

            // User Profile Answers
            [
                "answer" => "AI Skillz",
                "image" => "icons/ai.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Stocks & Trading Skillz",
                "image" => "icons/stock.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Money & Finance Skillz",
                "image" => "icons/finance.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Life Skillz",
                "image" => "icons/life.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Business & Money Skillz",
                "image" => "icons/coin.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Business Skillz",
                "image" => "icons/peoples.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Crypto & NFT Skillz",
                "image" => "icons/nft.png",
                "question_id" => 1,
                "user_id" => 0,
            ],
            [
                "answer" => "Bitcoin Skillz",
                "image" => "icons/bitcoin.png",
                "question_id" => 1,
                "user_id" => 0,
            ],

            [
                "answer" => "Linkedin",
                "image" => "icons/linkedin.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Instagram",
                "image" => "icons/instagram.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Tiktok",
                "image" => "icons/discord.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Facebook",
                "image" => "icons/facebook.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Through a friend",
                "image" => "icons/friend.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Youtube",
                "image" => "icons/youtube.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Google",
                "image" => "icons/google.png",
                "question_id" => 2,
                "user_id" => 0,
            ],
            [
                "answer" => "Other",
                "image" => "icons/other.png",
                "question_id" => 2,
                "user_id" => 0,
            ],


            [
                "answer" => "I want to start a business",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I need to know more about finance",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I want to trade/invest stocks and crypto",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I want to buy and hodl cryptocurrencies",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I want to learn about A.I",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I want to prepare for a changing workplace",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "I want to get rich",
                "question_id" => 3,
                "user_id" => 0,
            ],
            [
                "answer" => "Other reason",
                "question_id" => 3,
                "user_id" => 0,
            ],

            // [
            //     "answer" => "By helping me prepare for formal examination",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],
            // [
            //     "answer" => "I want to start a Business",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],
            // [
            //     "answer" => "I want to invest in Crypto",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],
            // [
            //     "answer" => "I want to prepare for a changing workplace",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],
            // [
            //     "answer" => "I am interested in stocks and shares",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],
            // [
            //     "answer" => "Other reason",
            //     "question_id" => 3,
            //     "user_id" => 0,
            // ],

        ];

        // for ($oceanId = 1; $oceanId <= 8; $oceanId++) {
        //     $startStageId = ($oceanId - 1) * 7 + 1;
        //     for ($stageId = $startStageId; $stageId < $startStageId + 7; $stageId++) {
        //         for ($lessonId = 1; $lessonId <= 3; $lessonId++) {
        //             $lessonQuestions = [];

        //             if ($lessonId === 1) {
        //                 $lessonQuestions = [
        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 1
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "question_id" => 1,
        //                         "answer"   => "Avoiding eye contact",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "question_id" => 1,
        //                         "answer"   => "Checking their phone frequently",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "question_id" => 1,
        //                         "answer"   => "Nodding and maintaining eye contact",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "question_id" => 1,
        //                         "answer"   => "Interrupting frequently",
        //                     ],

        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 2
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "question_id" => 2,
        //                         "answer"   => "To show that you are impatient",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "question_id" => 2,
        //                         "answer"   => "To demonstrate respect and allow the speaker to fully express their thoughts",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "question_id" => 2,
        //                         "answer"   => "To quickly get to your own points",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "To control the conversation",
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 3
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Crossing your arms",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Turning away from the speaker",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Facing the speaker and leaning slightly forward",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Looking around the room",
        //                     ],




        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 4
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => '"Uh-huh," "I see," and "Go on"',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Remaining silent",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Interrupting with your own stories",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Saying "Hmm" without looking at the speaker',
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 5
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Using long, complex sentences',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Speaking very quickly",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Using simple, direct language and pausing to gather your thoughts",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Avoiding eye contact',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 6
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'To confuse the audience',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "To ensure that your message is understood and relevant to the audience",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "To use as much jargon as possible",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'To make the conversation one-sided',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 7
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By making the message longer',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By using complex and technical terms",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "By making the message more accessible and understandable to a broader audience",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By excluding certain people from understanding the conversation',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 1 & Question 8
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => '"Uh-huh," "I see," and "Go on"',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Remaining silent",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Interrupting with your own stories",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Saying "Hmm" without looking at the speaker',
        //                     ],
        //                 ];
        //             } elseif ($lessonId === 2) {
        //                 $lessonQuestions = [
        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 1
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "The length of time it will take",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Its impact on long-term goals and deadlines",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "How easy the task is",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "How many people are involved",
        //                     ],

        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 2
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By sorting tasks by their complexity",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "By categorizing tasks into four quadrants based on importance and urgency",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By assigning tasks to different team members",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By estimating the time required for each task",
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 3
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Daily email checking; delegate it to someone else",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Planning a future project; schedule specific time to work on it regularly",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Answering an urgent client call; do it immediately",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Attending a social media event; ignore it completely",
        //                     ],




        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 4
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'It allows for more spontaneous activities',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "It helps in managing time effectively and staying organized",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "It eliminates all stress",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'It guarantees no interruptions',
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 5
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By providing a platform for social networking',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "By offering reminders and alerts for upcoming tasks and deadlines",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By making tasks more complicated",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By encouraging multitasking',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 6
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Avoid setting any deadlines',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Schedule breaks and avoid overloading your schedule",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Work continuously without breaks",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Frequently change your schedule',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 7
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'It makes the task seem more overwhelming',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "It provides a clearer path and manageable steps, making it easier to start",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "It adds more steps to the task, increasing complexity",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'It delays the completion of the task',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 8
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Completing the entire project in one sitting',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Setting specific milestones and rewarding yourself for achieving them",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Avoiding any form of breaks",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Only working on the project when you feel like it',
        //                     ],
        //                 ];
        //             } elseif ($lessonId === 3) {
        //                 $lessonQuestions = [
        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 1
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Ignore small purchases",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Use financial apps or spreadsheets to record all income and expenses",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Only track major expenses",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Rely on memory",
        //                     ],

        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 2
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Spend most on discretionary items first",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Prioritize essential needs, then savings, followed by discretionary spending",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Put all funds into savings",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Spend equally on all categories",
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 3
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Avoid tracking expenses",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Use cash for discretionary spending and set spending limits",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Ignore budget categories",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Spend first and save what's left",
        //                     ],




        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 4
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'To increase current spending power',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "To prepare for future needs and emergencies",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "To avoid investing",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'To reduce taxable income',
        //                     ],



        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 5
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => 'Stocks represent ownership, bonds are loans to entities, mutual funds pool money to invest in stocks and bonds',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Stocks are risk-free, bonds have high risk, mutual funds are only for short-term investments",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Stocks and bonds are the same, mutual funds are different",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Bonds represent ownership, stocks are loans to entities, mutual funds are for cash savings',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 6
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By investing only in high-risk options',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "By choosing investments that align with your risk tolerance and financial goals",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "By avoiding all investments",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'By investing all your money in one option',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 7
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'The color of the credit card',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Interest rates, repayment terms, and your ability to repay",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "The design of the loan application",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'How much credit you can get regardless of your income',
        //                     ],


        //                     // Ocean 1 & Stage 1 & Lesson 2 & Question 8
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Only make minimum payments',
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "is_correct" => 1,
        //                         "answer"   => "Pay more than the minimum payment and focus on high-interest debts first",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => "Ignore the debts",
        //                     ],
        //                     [

        //                         "stage_id" => $stageId,
        //                         "lesson_id" => $lessonId,
        //                         "ocean_id" => $oceanId,
        //                         "answer"   => 'Take out new loans to pay off old ones',
        //                     ],
        //                 ];
        //             }

        //             foreach ($lessonQuestions as $key => $question) {
        //                 if (isset($question['ocean_id']) && $question['ocean_id'] !== null) {
        //                     $currentQuestionId = $questionId + (int) floor($key / $answersPerQuestion);
        //                     $question['question_id'] = $currentQuestionId;
        //                     $newQuestions[] = $question;
        //                 }
        //             }

        //             $questionId += ceil(count($lessonQuestions) / $answersPerQuestion);
        //         }
        //     }
        // }

        // $batchSize = 32;
        // $lessonId = 0;

        // foreach ($newQuestions as $index => $question) {
        //     $newLessonId = $lessonId + ceil(($index + 1) / $batchSize);

        //     if ($question['lesson_id'] !== $newLessonId) {
        //         $newQuestions[$index]['lesson_id'] = $newLessonId;
        //     }
        // }

        // $answers = array_merge($questionAnswers, $newQuestions);


        collect($questionAnswers)->map(function ($item) {
            return QuestionAnswer::create($item);
        });
    }
}
