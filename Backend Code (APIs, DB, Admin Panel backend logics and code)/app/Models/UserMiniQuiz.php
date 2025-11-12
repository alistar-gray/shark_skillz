<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserMiniQuiz extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function stage() 
    {
        return $this->belongsTo(Stage::class, "stage_id");
    }

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function miniquiz() 
    {
        return $this->belongsTo(MiniQuiz::class, "mini_quiz_id");
    }
}
