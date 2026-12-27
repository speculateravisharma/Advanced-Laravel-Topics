<form method="POST"
        action="{{ route('file.store')}}"
        enctype="multipart/form-data" >
    @csrf

    <div>
        <label>Post Title</label>
        <input type="text" name="title">
    </div>

    <div>
        <label>Post Image</label>
        <input type="file" name="image">
    </div>

    <button type="submit">Upload</button>
</form>