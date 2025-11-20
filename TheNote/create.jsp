<%@ page contentType="text/html;charset=UTF-8" %>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Create — TheNote</title>
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
  <link rel="stylesheet" href="style.css">
</head>
<body>
<nav class="tn-nav"><div class="tn-brand">TheNote</div></nav>
<main class="container">
  <h2>Create New</h2>
  <form method="post" action="create">
    <div class="form-group">
      <label>Title</label>
      <input name="title" class="form-control" maxlength="255" required>
    </div>
    <div class="form-group">
      <label>Content</label>
      <textarea name="content" rows="8" class="form-control" required></textarea>
    </div>
    <button class="btn btn-primary">Create</button>
    <a href="posts" class="btn btn-link">Cancel</a>
  </form>
</main>
</body>
</html>
