<?php

use App\Http\Controllers\Posts\PostsController;
use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/dashboard', function () {
    //return view('dashboard');

    return auth()->user()->hasVerifiedEmail();
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';

Route::get('/admin-panel', function(){
    return view("admin.index");
})->middleware('auth')->can("is-admin");


Route::get('/create-posts', [PostsController::class,'createPost'])->middleware('auth');

Route::get('/update-posts/{id}', [PostsController::class,'updatePosts'])->middleware('auth');

Route::get('/all-posts', [PostsController::class, 'allPosts'])
    ->middleware('auth');

Route::get('/delete-posts/{id}', [PostsController::class, 'deletePosts'])
    ->middleware('auth');
