<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('badges', function (Blueprint $table) {
            $table->id();
            $table->string('goal_name'); // The name of the achievement (e.g., "Bitcoin Master", "Stage Finisher")
            $table->text('description')->nullable(); // Detailed description of the achievement
            $table->string('goal_type')->nullable(); // Could store types like "stage", "ocean", "quiz", "challenge", "wallet"

            // Specific achievement conditions
            $table->integer('number_of_stages')->nullable(); // To track achievements like completing 10 or 15 stages
            $table->integer('number_of_days')->nullable(); // To track number of days
            $table->integer('number_of_quests')->nullable(); // To track number of quests
            $table->integer('number_of_oceans')->nullable(); // To track achievements like completing multiple oceans
            $table->integer('number_of_challenges')->nullable(); // To track challenge quest-related achievements
            $table->integer('number_of_quizzes')->nullable(); // For achievements based on quiz completion

            $table->integer('required_sharkcoins')->nullable(); // For achievements related to wallet coins (e.g., 1000 or 5000 SharkCoins)

            // For challenge quest achievements based on points
            $table->integer('challenge_points')->nullable(); // To track "Baby Shark", "Mummy Shark", etc.

            // Badge and reward details
            $table->integer('coins_reward')->default(0); // The number of coins rewarded for completing the achievement

            // General information for different categories of achievements
            $table->integer('source_id')->nullable(); // Reference to specific categories of achievements (e.g., ocean, type)
            $table->string('level')->nullable(); // To track level-based achievements (e.g., Level 1, Level 2)

            // Icons or avatar for the achievement, along with a locked state
            $table->string('avatar')->default('/uploads/workout-plan/user-default.png'); // Displayed when achievement is unlocked
            $table->string('avatar_lock')->default('/uploads/workout-plan/FitFab-Achievements-Lock.png'); // Displayed when locked

            // Other achievement conditions
            $table->integer('user_id')->default(0); // If the achievement applies to a specific user
            $table->boolean('is_global')->default(false); // If the achievement applies to all users

            // Quests related fields
            $table->boolean('is_challenge_quest')->default(false); // To track challenge quest-related achievements
            $table->boolean('is_ocean_quest')->default(false); // To track ocean-specific achievements

            // Timestamps for tracking when the achievement was created or updated
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('badges');
    }
};
