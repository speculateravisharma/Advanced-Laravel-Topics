@foreach ($user as $user)
    @foreach ($user->posts as $post)
       { {{ $post->title }}  } <br>
    @endforeach
@endforeach
