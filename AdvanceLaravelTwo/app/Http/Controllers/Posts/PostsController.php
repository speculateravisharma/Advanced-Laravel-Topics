<?php

namespace App\Http\Controllers\Posts;

use App\Models\User;
use App\Http\Controllers\Controller;
use App\Models\Post;
use App\Models\Tag;
use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Http\Request;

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

    public function fileForm(){
        return view("upload-files");
    }

    
    public function storeFile(Request $request){

        $request->validate([
            'title' => 'required',
            'image.*' => 'required|image|max:2048',
        ]);

        // $path = $request->file("image")->store("posts");

        // return $path;    

        if($request->hasFile('image')){
            foreach($request->file('image') as $file) {
                $path = $file->store('posts');

                Post::create([    
                    'title' => $request->title,
                    'body' => 'Hello Laravel 1749',
                    'subtitle' => 'Hello Laravel 1749',
                    'image' => $path,
                    'views' => 0,
                    'user_id' => 1
                ]);
            }
        }
    
        // Post::create([

    
        //     'title' => $request->title,
        //     'body' => 'Hello Laravel 1749',
        //     'subtitle' => 'Hello Laravel 1749',
        //     'image' => $path,
        //     'views' => 0,
        //     'user_id' => 1
        // ]);

        // return redirect('/file-upload-form')
        //     ->with('success', 'File uploaded successfully!');
    }
}
