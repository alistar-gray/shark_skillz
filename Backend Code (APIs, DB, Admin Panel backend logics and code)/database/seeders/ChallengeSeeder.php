<?php

namespace Database\Seeders;

use App\Models\Challenge;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ChallengeSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        for ($oceanId = 1; $oceanId <= 8; $oceanId++) {
            $challenges = [
                [
                    "ocean_id" => $oceanId,
                    "title" => 'Challenge',
                    "level" => 'easy',
                    "status" => 'in_progress',
                    "reward_price" => 20,
                    "questions_count" => 10,
                    "description" => 'Answer 10 questions to reach next level',
                ],
            ];

            foreach ($challenges as $challenge) {
                Challenge::create($challenge);
            }
        }
    }
}
