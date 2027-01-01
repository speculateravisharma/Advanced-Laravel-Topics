<!DOCTYPE html>
<html>
<head>
    <title>All Posts</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

    <div class="container mt-4">

        <h1>All Posts</h1>

        @foreach($posts as $post)

            <h2>{{ $post->title }}</h2>

            @can('update',$post)
                <button class="btn btn-warning">Edit</button>
                <button class="btn btn-danger">Delete</button>
            @endcan

            

            <p>{{ $post->body }}</p>
            <br/>
            <hr>

        @endforeach

        <div class="mt-4">
            {{ $posts->links() }}
        </div>

    </div>

</body>
</html>