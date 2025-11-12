<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class UserOcean extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "ocean_id");
    }

    public function user() 
    {
        return $this->belongsTo(User::class, "user_id")->withTrashed();
    }

    public function userSelectedOcean() 
    {
        return $this->belongsTo(UserSelectedOption::class, "ocean_id", "source_id")->where("user_id", Auth::user()->id);
    }
}
