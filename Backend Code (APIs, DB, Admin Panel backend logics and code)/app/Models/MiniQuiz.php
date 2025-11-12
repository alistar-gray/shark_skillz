<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MiniQuiz extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function userMiniQuiz() 
    {
        return $this->hasOne(UserMiniQuiz::class, "mini_quiz_id");
    }

    public function scopeByOceanAndLevel($query, $oceanId, $stageId)
    {
        return $query->where('ocean_id', $oceanId)->where("stage_id", $stageId);
    }

    public function correctQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "mini_quiz_id");
    }

    public function ocean()
    {
        return $this->belongsTo(Ocean::class);
    }

    public function stage()
    {
        return $this->belongsTo(Stage::class);
    }

    public function isMiniQuizComplete()
    {
        return $this->hasOne(UserMiniQuiz::class, "mini_quiz_id")->where("status", "completed");
    }

    public function questions()
    {
        return $this->hasMany(Question::class, "mini_quiz_id");
    }

    public function userQuestionAnswers()
    {
        return $this->hasMany(UserQuestionAnswer::class, "mini_quiz_id");
    }

    public function userStageQuestionAnswers()
    {
        return $this->hasMany(UserQuestionAnswer::class, "stage_id");
    }
}
