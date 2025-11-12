<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UserPackage extends Model
{
    use HasFactory;
    protected $guarded = [];
    protected $appends = ['transaction_type_label'];


    public function getTransactionTypeLabelAttribute()
    {
        return ucwords(str_replace('_', ' ', $this->transaction_type));
    }

    public function package()
    {
        return $this->belongsTo(Package::class, "package_id");
    }

    public function badge()
    {
        return $this->belongsTo(Badge::class, "badge_id");
    }

    public function user() 
    {
        return $this->belongsTo(User::class, "user_id")->withTrashed();
    }
}
