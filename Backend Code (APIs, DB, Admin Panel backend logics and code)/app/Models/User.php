<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Spatie\Permission\Traits\HasRoles;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable, HasRoles, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'country',
        'email_verified_at',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
    ];

    public function paginatedUserQuests($perPage = 10)
    {
        return $this->userQuests()->paginate($perPage);
    }

    public function paginatedChallengeQuest($perPage = 10)
    {
        return $this->challengeQuest()->paginate($perPage);
    }

    public function profilePicture()
    {
        return $this->morphOne(Gallery::class, 'galleryable')->where("media_for", "profile_picture");
    }

    public function matchOtp()
    {
        return $this->hasOne(Otp::class, "user_id")->where("type", "forget_otp");
    }

    public function matchOtpEmail()
    {
        return $this->hasOne(Otp::class, "user_id")->where("type", "email_otp");
    }

    public function matchOtpForgot()
    {
        return $this->hasOne(Otp::class, "user_id")->where("type", "forget_otp");
    }

    public function userOcean()
    {
        return $this->hasOne(UserSelectedOption::class, "user_id");
    }

    public function userTopics()
    {
        return $this->hasMany(UserQuestionAnswer::class, "user_id")->where("type", "user_profile");
    }

    public function badges()
    {
        return $this->belongsToMany(Badge::class, 'user_badges')
            ->withTimestamps()
            ->withPivot('user_id');
    }

    public function stages()
    {
        return $this->hasMany(UserMiniQuiz::class, 'user_id');
    }

    public function quizzes()
    {
        return $this->hasMany(UserMiniQuiz::class, "user_id");
    }

    public function challengeQuest()
    {
        return $this->hasMany(UserChallenge::class, "user_id");
    }

    public function userQuests()
    {
        return $this->hasMany(UserQuest::class, "user_id");
    }

    public function dailyStreak() 
    {
        return $this->hasMany(UserLogin::class, "user_id");
    }

    public function userOceans() 
    {
        return $this->hasMany(UserAchievement::class, "user_id");
    }

    public function purchaseCoins() 
    {
        return $this->hasMany(UserPackage::class, "user_id")->whereNot("package_id", 0);
    }

    public function cards()
    {
        return $this->hasMany(UserCard::class, 'user_id', 'id');
    }
}
