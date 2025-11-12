<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Lesson extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class);
    }

    public function stage() 
    {
        return $this->belongsTo(Stage::class);
    }

    public function miniquiz() 
    {
        return $this->belongsTo(MiniQuiz::class);
    }

    public function userMiniQuiz() 
    {
        return $this->belongsTo(UserMiniQuiz::class, "stage_id", "stage_id");
    }

    public function isLessonComplete() 
    {
        return $this->hasOne(UserLesson::class, "lesson_id")->where("status", "completed");
    }

    public function questions()
    {
        return $this->hasMany(Question::class, "lesson_id");
    }

    public function userQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "lesson_id");
    }

    public function userStageQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "stage_id");
    }


}
