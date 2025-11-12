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
        Schema::create('questions', function (Blueprint $table) {
            $table->id();
            $table->integer("qst_no")->nullable()->default(0);
            $table->text("question")->nullable();
            $table->integer("stage_id")->nullable();
            $table->integer("ocean_id")->nullable();
            $table->integer("lesson_id")->nullable();
            $table->integer("mini_quiz_id")->nullable();
            $table->integer("quest_id")->nullable();
            $table->integer("challenge_id")->nullable();
            $table->string('question_audio')->nullable();
            $table->string("type")->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('questions');
    }
};
