<?php

namespace Database\Seeders;

use App\Models\Lesson;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class LessonSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {

        $lessons = [];

        $lessonData = [
            [
                "name" => "Develop active listening and clear articulation",
                "description" => "<p><strong>Active Listening:</strong> Pay full attention to the speaker, avoid interrupting, and show that you are listening through body language and verbal acknowledgments. 
                                  <strong>Clear Articulation:</strong> Practice speaking clearly and concisely. Use simple, direct language and avoid jargon when unnecessary. Tailor your message to your audience to ensure understanding.</p>",
            ],
            [
                "name" => "Prioritize tasks and manage your time efficiently",
                "description" => "<p><strong>Prioritization:</strong> Identify tasks based on their importance and urgency. Use tools like the Eisenhower Matrix to categorize tasks and focus on what truly matters. 
                                  <strong>Scheduling:</strong> Create a daily or weekly schedule. Allocate specific time blocks for tasks and stick to them. Use planners or digital calendars to keep track of deadlines and appointments. 
                                  <strong>Avoiding Procrastination:</strong> Break larger tasks into smaller, manageable parts. Set specific, short-term goals and reward yourself for meeting them to stay motivated.</p>",
            ],
            [
                "name" => "Understand and manage your finances responsibly",
                "description" => "<p><strong>Budgeting:</strong> Track your income and expenses. Create a budget that allocates funds for essential needs, savings, and discretionary spending. Stick to this budget to avoid overspending.<br> 
                                  <strong>Saving and Investing:</strong> Set aside a portion of your income for savings. Learn about different investment options (e.g., stocks, bonds, mutual funds) and the risks and returns associated with each.<br>
                                  <strong>Debt Management:</strong> Understand the terms of any loans or credit you take on. Aim to pay off debts as quickly as possible to avoid high-interest payments. Develop a plan to manage and reduce debt effectively.<br><br>
                                  Mastering these life skills can significantly enhance your personal and professional life, leading to better relationships, productivity, and financial stability.</p>",
            ],
        ];

        for ($oceanId = 1; $oceanId <= 8; $oceanId++) {
            $startStageId = ($oceanId - 1) * 7 + 1;

            for ($stageId = $startStageId; $stageId < $startStageId + 7; $stageId++) {
                foreach ($lessonData as $lesson) {
                    $lessons[] = [
                        "ocean_id" => $oceanId,
                        "stage_id" => $stageId,
                        "name" => $lesson['name'],
                        "description" => $lesson['description'],
                        "total_questions" => 2,
                    ];
                }
            }
        }

        collect($lessons)->map(function ($item) {
            return Lesson::create($item);
        });
    }
}
