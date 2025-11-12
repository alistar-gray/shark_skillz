<?php

namespace Database\Seeders;

use App\Models\Quest;
use App\Models\UserQuest;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class QuestSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        for ($oceanId = 1; $oceanId <= 8; $oceanId++) {
            $quests = [
                [
                    "ocean_id" => $oceanId,
                    "title" => 'Quest 1',
                    "level" => 'easy',
                    "status" => 'in_progress',
                    "reward_price" => 20,
                    "questions_count" => 8,
                    "description" => 'Answer 8 questions to reach next level',
                ],
                [
                    "ocean_id" => $oceanId,
                    "title" => 'Quest 2',
                    "level" => 'medium',
                    "status" => 'locked',
                    "reward_price" => 30,
                    "questions_count" => 12,
                    "description" => 'Answer 12 questions to reach next level',
                ],
                [
                    "ocean_id" => $oceanId,
                    "title" => 'Quest 3',
                    "level" => 'hard',
                    "status" => 'locked',
                    "reward_price" => 50,
                    "questions_count" => 16,
                    "description" => 'Answer 16 questions to reach next level',
                ],
            ];

            foreach ($quests as $quest) {
                Quest::create($quest);
            }
        }

        // $oceanIds = range(1, 8);
        // $questId = 1;

        // foreach ($oceanIds as $index => $oceanId) {
        //     $questId = ($index * 4) + 1;
        //     UserQuest::create([
        //         'user_id' => 0,
        //         'ocean_id' => $oceanId,
        //         'quest_id' => $questId,
        //     ]);
        // }
    }
}
