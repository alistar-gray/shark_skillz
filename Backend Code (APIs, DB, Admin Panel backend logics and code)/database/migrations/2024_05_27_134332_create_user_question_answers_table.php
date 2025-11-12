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
        Schema::create('user_question_answers', function (Blueprint $table) {
            $table->id();
            $table->integer("question_id")->nullable();
            $table->boolean("is_correct")->default(0);
            $table->integer("user_id")->nullable();
            $table->integer("lesson_id")->nullable();
            $table->integer("mini_quiz_id")->nullable();
            $table->integer("answer_id")->nullable();
            $table->integer("stage_id")->nullable();
            $table->integer("quest_id")->nullable();
            $table->integer("challenge_id")->nullable();
            $table->integer("source_id")->nullable();
            $table->string("type")->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_question_answers');
    }
};
