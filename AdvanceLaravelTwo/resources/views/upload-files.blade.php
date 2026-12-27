@if(session('success'))
    <p style="color: green;">
        {{ session('success') }}
    </p>
@endif

@if($errors->any())
    @foreach($errors->all() as $error)
        <p style="color: red;">{{ $error }}</p>
    @endforeach
@endif

<form method="POST"
      action="{{ route('file.store') }}"
      enctype="multipart/form-data">

    @csrf

    <div>
        <label>Post Title</label>
        <input type="text" name="title">
    </div>

    <div>
        <label>Post Image</label>
        <input type="file" name="image[]" multiple>
    </div>

    <button type="submit">Upload</button>

</form>