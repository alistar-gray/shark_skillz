<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserQuest extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function quest() 
    {
        return $this->belongsTo(Quest::class, "quest_id");
    }

    public function userQuestQuestionAnswers() 
    {
        return $this->hasMany(UserQuestionAnswer::class, "quest_id", "quest_id")->where("type", "quest");
    }
}
