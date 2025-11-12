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
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->nullable();
            $table->string("country")->nullable();
            $table->string("flag")->default("US")->nullable();
            $table->string("image")->nullable();
            $table->boolean("is_agreed")->default(0);
            $table->string("signup_platform")->default("app");
            $table->string("platform_id")->nullable();
            $table->float("total_coins")->default(200);
            $table->string("stripe_customer_id")->nullable();
            $table->string("type")->nullable();
            $table->timestamp('email_verified_at')->nullable();
            $table->string('password')->nullable();
            $table->softDeletes();
            $table->rememberToken();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('users');
    }
};
