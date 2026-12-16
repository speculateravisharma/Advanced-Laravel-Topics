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
        $post = Post::find(4);

        if (!$post) {
            return 'Post ID 4 not found!';
        }

        // Attach tags with Post (only if not already attached)
        $post->tags()->syncWithoutDetaching([1, 2, 3]);

        $posts = $post->tags;

        // Get all related tags
        $tags = $post->tags;

        return view("tag-post", compact("tags","posts"));
    }

}
