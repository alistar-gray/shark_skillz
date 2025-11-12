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
        Schema::create('mini_quizzes', function (Blueprint $table) {
            $table->id();
            $table->integer("ocean_id")->nullable();
            $table->integer("stage_id")->nullable();
            $table->string("name");
            $table->text("image")->nullable();
            $table->text("description")->nullable();
            $table->string('mini_quiz_audio')->nullable();
            $table->unsignedBigInteger("total_questions")->nullable();
            $table->boolean("is_published")->default(false);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('mini_quizzes');
    }
};
