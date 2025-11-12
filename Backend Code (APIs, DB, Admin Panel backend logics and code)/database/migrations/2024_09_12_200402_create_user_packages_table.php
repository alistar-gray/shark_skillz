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
        Schema::create('user_packages', function (Blueprint $table) {
            $table->id();
            $table->integer("user_id")->default(0);
            $table->integer("package_id")->default(0);
            $table->integer("badge_id")->default(0);
            $table->float("amount")->default(0);
            $table->integer("coins")->default(0);
            $table->date("date")->nullable();
            $table->time("time")->nullable();
            $table->string("coin_type")->nullable();
            $table->string("transaction_type")->nullable();
            $table->string("type")->default("one_time_purchase");
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_packages');
    }
};
