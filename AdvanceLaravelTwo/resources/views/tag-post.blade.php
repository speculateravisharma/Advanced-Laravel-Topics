{{-- @foreach($tags as $tag)
    <h3>{{ $tag->name }}</h3>
@endforeach --}}

@foreach($posts as $post)
    <h3>{{ $post->title }}</h3>
@endforeach