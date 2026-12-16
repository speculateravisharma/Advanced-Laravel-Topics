<?php

namespace App\Providers;

use App\Models\Post\Post;
use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Route;

class CustomRouteProvider extends ServiceProvider
{
    /**
     * Register services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        //Route::pattern('id','[0-9]+');
        Route::model('postId', Post::class);
    }
}
