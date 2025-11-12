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
        Schema::create('challenges', function (Blueprint $table) {
            $table->id();
            $table->integer("ocean_id")->nullable();
            $table->integer("user_id")->default(0);
            $table->string("title")->nullable();
            $table->string("level")->nullable();
            $table->string("status")->nullable();
            $table->float("time")->default(120);
            $table->float("reward_price")->nullable();
            $table->integer("questions_count")->nullable();
            $table->text("description")->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('challenges');
    }
};
