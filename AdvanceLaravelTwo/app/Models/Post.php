<?php

namespace App\Models;

use App\Models\Scopes\ActiveScope;
use App\Models\Tag;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\SoftDeletes;

class Post extends Model
{

    use SoftDeletes;

    protected $fillable = [
        'title',
        'user_id',
        'subtitle',
        'body',
        'image',
    ];

    // protected function title():Attribute {
    //     return Attribute::make(
    //         get:fn($value) => ucwords($value)
    //     );
    // }

    // protected function title():Attribute {
    //     return Attribute::make(
    //         set: fn($value) => ucwords($value)
    //     );
    // }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function tags(): BelongsToMany
    {
        return $this->belongsToMany(Tag::class);
    }

    
    // public function scopeStatus($query)
    // {
    //     return $query->where('status', 1);
    // }

    // public function scopeUserId($query, $userId)
    // {
    //     return $query->where("user_id",$userId);
    // }

    // public function scopeHasTags($query)
    // {
    //     echo $query->whereHas("tags");
    //     echo "<br/>";
    // }

    // public static function booted(){
    //     static::withoutGlobalScopes();
    // }

    

}
