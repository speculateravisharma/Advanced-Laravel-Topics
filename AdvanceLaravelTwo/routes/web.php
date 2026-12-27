<?php

use App\Models\User;
use App\Models\Post;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Route;
use App\Models\Profile;

use App\Http\Controllers\Posts\PostsController;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/create-user', function () {

    // App\Models\Tag::create([
    //     'name' => "Tech",
    // ]);

    $post = App\Models\Post::find(7);

    $post->update([
        "title" => "new title updated"

    ]);

    // App\Models\User::create([
    //     'name'=>'Deepika',
    //     'email' => 'Deepika@gmail.com',
    //     'password' =>'password123',
    // ]);

    // Post::create([
    //     'title' => 'Title for post seven',
    //     'body' => 'bio 7',
    //     'subtitle' => 'bio 7',
    //     'user_id' => 2,
    //     'image' => 'pic.png'
    // ]);

    return 'Each word capitalize successfully!';

});

Route::get('/get-user-profile', function () {

    $profile  = App\Models\Profile::find(3);
    return $profile->user;

});


Route::get('/get-user-post', function () {

    // Find a single user
    $user = \App\Models\User::findOrFail(1);

    // Create a post for this user
    $user->posts()->create([
        'title' => 'My Fourth Post',
        'body' => 'Hello Laravel 4',
        'subtitle' => 'Hello Laravel 4',
        'image' => 'laravel.png',
    ]);

    // Load the user's posts
    $user->load('posts');

    // Return the view
    return view('post-user', compact('user'));

});


Route::get('/get-tags-posts', [PostsController::class, 'ManyToMany']);

Route::get('/scope-posts', [PostsController::class, 'MyScopes']);

Route::get('/all-posts', [PostsController::class, 'accessors']);

Route::get('/all-posts-stats', [PostsController::class, 'postStat']);

Route::get('/all-posts-query', [PostsController::class, 'queryBuilder']);

Route::get('/file-upload-form', [PostsController::class, 'fileForm']);

Route::post('/store-file-upload-form', [PostsController::class, 'storeFile'])->name("file.store");

