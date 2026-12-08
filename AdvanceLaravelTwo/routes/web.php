<?php

use GuzzleHttp\Middleware;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

// Route::get('/post/{id}', function ($id) {
//     return "Post with the ID: " . $id;
// });

// Route::get("/posts/{slug}/comments/{comment}", function($slug, $comment) {
//     return "here is the post slug:" . $slug . "here is its comments: " . $comment;
// });

// Route::get('/user/{name?}', function ($name = "Guest User") {
//     return 'Your name is: ' . $name;
// });

Route::prefix("posts")->name("posts.")->middleware("age:12")->group(function(){
    Route::get("/", function(){
        return view("all-posts");
    })->middleware("age:12")->name("all.posts");   //posts.all.posts

    Route::get("/post/{id}", function($id){        
        return "here is the post with id of :" . $id;
    })->name("single");

    Route::get("/delete-post/{id}", function($id){        
        return "post deleted with id of :" . $id;
    })->name("delete.post");
});