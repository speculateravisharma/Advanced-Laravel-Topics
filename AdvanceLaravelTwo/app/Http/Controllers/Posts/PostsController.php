<?php

namespace App\Http\Controllers\Posts;

use App\Models\User;
use App\Http\Controllers\Controller;
use App\Models\Post;
use App\Models\Tag;
use Illuminate\Support\Facades\DB;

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
        $posts = Post::with('tags')->get();

        $postsWithUserProfile = Post::whereHas('user.profile')->get();
        
        $posts = Post::with('user')->get();

        return view('accessors',compact('posts'));
    }


    public function postStat(){

        // $user = User::find(1);

        // return $user->posts()->onlyTrashed()->get();

        //Post::withTrashed()->find(4)->restore();

        // $post = Post::find(6);
        // $post->delete();

        $posts = Post::onlyTrashed()->paginate(1);

        return view("all-posts",compact("posts"));
  
    }    

    public function queryBuilder(){
        //$posts = DB::table("posts")->where("status",1)->get();
        $posts = Post::where('status',1)->get();
        return $posts;
    }
}
