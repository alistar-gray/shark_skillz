<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Challenge extends Model
{
    use HasFactory;
    protected $guarded = [];
    protected $appends = ['total_questions'];
    
    public function getTotalQuestionsAttribute()
    {
        return 10;
    }

    public function userChallenge() 
    {
        return $this->hasOne(UserChallenge::class, "challenge_id");
    }

    public function scopeByOceanAndLevel($query, $oceanId, $level)
    {
        return $query->where('ocean_id', $oceanId)->where('level', $level);
    }

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function correctQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "challenge_id");
    }
}
