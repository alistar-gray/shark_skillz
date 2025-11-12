<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserAchievement extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function stage() 
    {
        return $this->belongsTo(Stage::class, "achievement_id");
    }

    public function userStage() 
    {
        return $this->belongsTo(Stage::class, "stage_id");
    }

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function user() 
    {
        return $this->belongsTo(Ocean::class, "user_id");
    }

}
