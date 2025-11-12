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
        Schema::create('user_selected_options', function (Blueprint $table) {
            $table->id();
            $table->integer("user_id")->nullable();
            $table->integer("source_id")->nullable();
            $table->string("type")->nullable();
            $table->integer("related_id")->nullable();
            $table->string("related_type")->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_selected_options');
    }
};
