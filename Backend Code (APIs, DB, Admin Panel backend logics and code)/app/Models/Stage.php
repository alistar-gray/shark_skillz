<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Stage extends Model
{
    use HasFactory;
    protected $guarded = [];
    protected $appends = ['stage_number'];
    private static $sequenceIndex = 1;

    public function getStageNumberAttribute()
    {
        return self::$sequenceIndex++;
    }

    public function questions() 
    {
        return $this->hasMany(Question::class, "stage_id");
    }

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function userStage()
    {
        return $this->morphOne(UserAchievement::class, 'achievement');
    }

    public function isStageComplete() 
    {
        return $this->hasOne(UserMiniQuiz::class, "stage_id");
    }

    public function userStars() 
    {
        return $this->hasOne(UserStar::class, "stage_id");
    }

}
