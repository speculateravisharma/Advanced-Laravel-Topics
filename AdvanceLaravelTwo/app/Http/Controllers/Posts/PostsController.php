<?php

namespace App\Http\Controllers\Posts;

use App\Models\User;
use App\Http\Controllers\Controller;
use App\Models\Post;
use App\Models\Tag;

class PostsController extends Controller
{
    public function show(Post $post)
    {
        return $post;
    }    
    
    public function ManyToMany()
    {

        $tags = Tag::with("posts")->get();

        return view("tags-posts",compact("tags"));
    }

    public function MyScopes() {

        $posts = Post::all();

        $postsforUser2 = Post::where("user_id",2)->get();

        return $posts;

    }

    
    
    public function accessors()
    {
        // Get all posts with their tags
        $posts = Post::with('tags')->get();

        // Get posts having a user profile
        $postsWithUserProfile = Post::whereHas('user.profile')->get();

        

        //Get posts having the Sport tag
        // $postsWithTagSport = Post::whereHas('tags', function ($q) {
        //     $q->where('name', 'Sport');
        // })->with(['tags' => function ($q) {
        //     $q->where('name', 'Sport');
        // }])->get();

        $posts = Post::with('user')->get();

        return view('accessors',compact('posts'));

    }


    public function postStat(){

        //$users = User::withCount("posts")->get();

        $users = User::withCount([
            "post as published_count_posts" => function($q){
                $q->where("status",1);
            }
        ])->get();
        
        // foreach($users as $user){
        //     echo $user->name . "-" . $user->posts_count;
        //     echo "<br/>";
        // }

        //return view("all-posts",compact("users"));

        return $users;
    }

    
}
