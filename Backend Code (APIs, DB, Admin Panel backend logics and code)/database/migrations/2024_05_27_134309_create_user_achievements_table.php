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
        Schema::create('user_achievements', function (Blueprint $table) {
            $table->id();
            $table->integer("user_id")->nullable();
            $table->dateTime("start_date_time")->nullable();
            $table->dateTime("end_date_time")->nullable();
            $table->string("stars")->nullable();
            $table->string("accuracy")->nullable();
            $table->string("time")->nullable();
            $table->float("spend_coins")->nullable();
            $table->integer("ocean_id");
            $table->integer("stage_id");
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_achievements');
    }
};
