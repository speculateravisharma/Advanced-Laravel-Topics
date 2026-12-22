@foreach ($users as $user)
    {{ $user->name }} - {{ $user->posts_count }} posts 
@endforeach