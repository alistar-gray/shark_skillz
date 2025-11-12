<?php

namespace Database\Seeders;

// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call(RoleSeeder::class);
        $this->call(TopicSeeder::class);
        $this->call(OceanSeeder::class);
        $this->call(StageSeeder::class);
        $this->call(LessonSeeder::class);
        $this->call(QuestionSeeder::class);
        $this->call(QuestionAnswerSeeder::class);
        $this->call(UserSeeder::class);
        $this->call(QuestSeeder::class);
        $this->call(ChallengeSeeder::class);
        $this->call(PackageSeeder::class);
        $this->call(BadgeSeeder::class);
    }
}
