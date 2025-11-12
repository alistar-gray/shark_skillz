<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserSelectedOption extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function user() 
    {
        return $this->belongsTo(User::class, "user_id")->withTrashed();
    }

    public function ocean() 
    {
        return $this->belongsTo(Ocean::class, "source_id");
    }
}
