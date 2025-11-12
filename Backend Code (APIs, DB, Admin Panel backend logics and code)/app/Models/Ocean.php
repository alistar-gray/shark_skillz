<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Ocean extends Model
{
    use HasFactory;
    protected $guarded = [];
    protected $appends = ['percentage'];
    protected $hidden = ['questionsExtra', 'userAnswersExtra'];


    public function questionsExtra()
    {
        return $this->hasMany(Question::class, "ocean_id");
    }

    public function userAnswersExtra()
    {
        return $this->hasMany(UserQuestionAnswer::class, "source_id")
            ->where(["type" => "ocean", "is_correct" => 1, "user_id" => Auth::user()->id]);
    }

    public function getPercentageAttribute()
    {
        $totalQuestions = $this->questionsExtra->count();
        $answeredQuestions = $this->userAnswersExtra->count();
        return ($totalQuestions > 0) ? round(($answeredQuestions / $totalQuestions) * 100, 2) : 0;
    }

    public function userOcean()
    {
        return $this->morphOne(Ocean::class, 'ocean');
    }

    public function userSelectedOcean()
    {
        return $this->hasOne(UserOcean::class, "ocean_id");
    }

    public function userSelectedOption()
    {
        return $this->hasOne(UserSelectedOption::class, 'source_id');
    }

    public function completionPercentage()
    {
        return $this->hasOne(UserOceanPercentage::class, "ocean_id")->where("user_id", Auth::id());
    }

    public function stages()
    {
        return $this->hasMany(Stage::class, "ocean_id");
    }

    public function quests()
    {
        return $this->hasMany(Quest::class, "ocean_id");
    }

    public function challenges()
    {
        return $this->hasMany(Challenge::class, "ocean_id");
    }
}
