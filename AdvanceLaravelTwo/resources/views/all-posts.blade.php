<link
    href="https://cdn.jsdeliver.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
    rel="stylesheet"
/>

@foreach ($posts as $post)
    {{ $post->title }}
@endforeach

{{ $posts->links() }}