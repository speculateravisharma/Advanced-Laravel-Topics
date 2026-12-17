<?php

namespace App\Http\Controllers\Posts;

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
        // // Find Post with ID 4
        $post = Post::find(4);

        //$post->tags()->attach([1,2]);

        if (!$post) {
            return 'Post ID 4 not found!';
        }

        // // Get tags associated with Post ID 4
        // $tags = $post->tags;

        // // Get all posts
        // $posts = Post::all();

        // // Return Blade view
        // return view('tag-post', compact('tags', 'posts'));

        //$posts = Post::with("tags")->get();

        return $post->tags;
    }


}
