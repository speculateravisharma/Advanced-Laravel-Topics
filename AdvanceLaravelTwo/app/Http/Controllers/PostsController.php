<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Post\Post;

class PostsController extends Controller
{
   protected $fillable = [
        "user_id",
        "bio",
        "phone",
   ];
}
