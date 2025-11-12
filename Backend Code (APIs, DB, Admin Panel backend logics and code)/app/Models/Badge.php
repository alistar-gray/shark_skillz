<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Badge extends Model
{
    use HasFactory;
    protected $guarded = [];

    public function userBadge() 
    {
        return $this->hasOne(UserBadge::class, "badge_id");
    }
}
