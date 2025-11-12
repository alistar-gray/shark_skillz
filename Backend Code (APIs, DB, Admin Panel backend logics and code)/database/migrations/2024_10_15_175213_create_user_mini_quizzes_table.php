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
        Schema::create('user_mini_quizzes', function (Blueprint $table) {
            $table->id();
            $table->integer("user_id")->nullable();
            $table->integer("ocean_id")->nullable();
            $table->integer("stage_id")->nullable();
            $table->integer("mini_quiz_id")->nullable();
            $table->string("accuracy")->nullable();
            $table->float("spend_coins")->nullable();
            $table->string("stars")->nullable();
            $table->string("status")->default("in_progress");
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_mini_quizzes');
    }
};
