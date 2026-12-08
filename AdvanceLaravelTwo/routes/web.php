<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/post/{id}', function ($id) {
    return "Post with the ID: " . $id;
});

Route::get("/posts/{slug}/comments/{comment}", function($slug, $comment) {
    return "here is the post slug:" . $slug . "here is its comments: " . $comment;
});

Route::get('/user/{name?}', function ($name = "Guest User") {
    return 'Your name is: ' . $name;
});