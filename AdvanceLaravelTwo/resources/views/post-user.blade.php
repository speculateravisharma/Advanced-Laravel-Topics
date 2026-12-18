
<h2>User Posts</h2>

<h3>User Name: {{ $user->name }}</h3>

@foreach ($user->posts as $post)

    <p>{{ $post->title }}</p>

@endforeach
