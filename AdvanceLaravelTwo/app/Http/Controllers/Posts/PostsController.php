<?php

namespace App\Http\Controllers\Posts;

use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Gate;
use App\Models\User;
use App\Http\Controllers\Controller;
use App\Models\Post;
use App\Models\Tag;
use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;

class PostsController extends Controller
{
    use AuthorizesRequests;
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
            'image' => 'required',
            'image.*' => 'required|image|max:2048',
        ]);

        $path = $request->file('image')->store('posts','public');

        Post::create([
            'title' => $request->title,
            'body' => 'Hello Laravel',
            'subtitle' => 'Hello Laravel',
            'image' => $path,
            'view' => 0,
            'user_id' => 1
        ]);

        return back()->with('success', 'Images uploaded successfully!');
    }

    public function displayImage($id){

        $post = Post::find($id);

        return Storage::disk('local')->get('test.txt');
    }

    public function updatePosts($id) {

        $post = Post::find($id);
        
        $this->authorize('update',$post);

        $post->update([
            'title' => 'Updated with new Policies from user with current ID',
            'body' => 'Hello Laravel 0847',
            'subtitle' => 'Hello Laravel 0847',
            'image' => 'image.png',
            'view' => 0,
        ]);

        return 'Post updated successfully!';
    }


    public function deletePosts($id) {

        $post = Post::find($id);
        
        $this->authorize('delete',$post);

        $post->forceDelete();

        return 'Deleted successfully!';
    }



    public function allPosts()
    {
        Post::withTrashed()->find(29)->restore();
        $posts = Post::paginate(2);

        return view("all-posts", compact("posts"));
    }
}
