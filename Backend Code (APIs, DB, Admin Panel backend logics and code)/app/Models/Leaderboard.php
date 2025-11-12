<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Leaderboard extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class);
    }

    public function user() 
    {
        return $this->belongsTo(User::class)->withTrashed();
    }

    public function challenge() 
    {
        return $this->belongsTo(Challenge::class);
    }
}
