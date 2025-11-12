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
        Schema::create('user_cards', function (Blueprint $table) {
            $table->id();
            $table->text('cardholder_name')->nullable();
            $table->text('customer_id')->nullable();
            $table->string('brand')->nullable();
            $table->string('last4digit')->nullable();
            $table->string('first4digit')->nullable();
            $table->string('card_type')->nullable();
            $table->text('card_details')->nullable();
            $table->boolean("default_card")->default(0);
            $table->enum('status', ['active', 'in-active'])->default('active');
            $table->integer('user_id');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_cards');
    }
};
