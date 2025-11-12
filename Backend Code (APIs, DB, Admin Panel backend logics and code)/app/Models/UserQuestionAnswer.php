<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserQuestionAnswer extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function questions() 
    {
        return $this->belongsTo(Question::class, "question_id");
    }

    public function question() 
    {
        return $this->belongsTo(Question::class, "question_id");
    }

    public function answer() 
    {
        return $this->belongsTo(QuestionAnswer::class, "source_id");
    }

}
