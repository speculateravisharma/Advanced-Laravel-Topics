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

    // Create User
    // $user = User::firstOrCreate(
    //     ['email' => 'john2@example.com'],
    //     [
    //         'name' => 'John Doe',
    //         'password' => Hash::make('123456')
    //     ]
    // );

    // // Create User Profile
    // $user->profile()->firstOrCreate(
    //     [],
    //     [
    //         'bio' => 'Laravel Developer',
    //         'phone' => '8376984180',
    //         'address' => 'New Delhi'
    //     ]
    // );

    // Create Post
    // Post::create([
    //     'title' => 'title',
    //     'body' => 'bio 2',
    //     'subtitle' => '019938923',
    // ]);

    App\Models\Tag::create([
        'name' => "Tech",
    ]);

    return 'User, profile and post created successfully!';

});




Route::get('/get-user-profile', function () {

    // $user = User::where('email', 'john2@example.com')->first();

    // if (!$user) {
    //     return 'User not found!';
    // }

    // if (!$user->profile) {
    //     return 'Profile not found!';
    // }

    // return $user->profile->bio;

    $profile  = App\Models\Profile::find(3);
    return $profile->user;

});

Route::get("/get-user-post",function(){
    
    $user = \App\Models\User::with('posts')->get();

    // return $user->posts;

    // foreach($user->posts as $post) {
    //     echo $post->title;
    // }

    return view("post-user",compact("user"));

    // $post = \App\Models\Post\Post::find(3);

    // return $post->user;

    $user->posts()->create([
        'title'=>'My Fourth Post',
        'body'=>'Hello Laravel 4',
        'subtitle'=>'Hello Laravel 4',
        'image'=>'laravel.png',
    ]);

});

Route::get('/get-tags-posts', [PostsController::class, 'ManyToMany']);