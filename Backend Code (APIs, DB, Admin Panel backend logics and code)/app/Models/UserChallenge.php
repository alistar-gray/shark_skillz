<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserChallenge extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function ocean()
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function challenge() 
    {
        return $this->belongsTo(Challenge::class, "challenge_id");
    }

    public function userChallengeQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "challenge_id", "challenge_id")->where("type", "challenge");
    }
}
