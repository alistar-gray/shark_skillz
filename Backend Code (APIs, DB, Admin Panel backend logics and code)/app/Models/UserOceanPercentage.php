<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class UserOceanPercentage extends Model
{
    use HasFactory;
    protected $guarded = [];
    protected $appends = ['percentage'];
    protected $hidden = ['totalStages', 'completedStages'];

    public function totalStages()
    {
        return $this->hasMany(Stage::class, "ocean_id", "ocean_id"); 
    }

    public function completedStages()
    {
        return $this->hasMany(UserMiniQuiz::class, "ocean_id", "ocean_id")
            ->where("user_id", Auth::id());
    }

    public function getPercentageAttribute()
    {
        $totalStages = $this->totalStages()->count();
        $completedStages = $this->completedStages()->count();

        return ($totalStages > 0) ? round(($completedStages / $totalStages) * 100, 2) : 0;
    }
}
