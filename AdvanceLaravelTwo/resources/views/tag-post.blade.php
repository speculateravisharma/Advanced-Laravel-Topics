{{-- @foreach($tags as $tag)
    <h3>{{ $tag->name }}</h3>
@endforeach --}}

{{-- @foreach($posts as $post)
    <h3>{{ $post->title }}</h3>
@endforeach --}}



<!DOCTYPE html>
<html>
<head>
    <title>Tags to Posts</title>
</head>
<body>

    <h3>Tags</h3>

    @foreach($tags as $tag)
        <div>{{ $tag->name }}</div>
    @endforeach

    <h3>Posts</h3>

    @foreach($posts as $post)
        <div>{{ $post->title }}</div>
    @endforeach

</body>
</html>
