<?php

namespace App\Http\Controllers\Posts;

use App\Models\User;
use App\Http\Controllers\Controller;
use App\Models\Post;
use App\Models\Tag;
use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Builder;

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

        $posts = Post::onlyTrashed()->paginate(1);        

        Post::withTrashed()->find(4)->restore();
  
    }    

    
    public function queryBuilder()
    {
        
        Post::withTrashed()->find(4)->restore();

        $posts = DB::table('posts')
            ->join('users', 'users.id', '=', 'posts.user_id')
            ->where('posts.status', 1)
            ->orderBy('posts.created_at', 'desc')
            ->select('posts.*', 'users.name')
            ->get();

        
        $posts = Post::where('status', 1)
            ->where(function (Builder $query): void {
                $query->where('views', '>', 100);
                $query->orWhere("user_id", 1);
            })
            ->get();

        return $posts;

    }

}
