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
        Schema::create('question_answers', function (Blueprint $table) {
            $table->id();
            $table->text("answer")->nullable();
            $table->integer("question_id")->nullable();
            $table->integer("stage_id")->nullable();
            $table->integer("lesson_id")->nullable();
            $table->integer("mini_quiz_id")->nullable();
            $table->integer("ocean_id")->nullable();
            $table->integer("quest_id")->nullable();
            $table->integer("challenge_id")->nullable();
            $table->string('answer_audio')->nullable();
            $table->integer("user_id")->default(0);
            $table->text("image")->nullable();
            $table->boolean("is_correct")->default(0);
            $table->boolean("is_active")->default(1);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('question_answers');
    }
};
