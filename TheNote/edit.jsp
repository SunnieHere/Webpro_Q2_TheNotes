<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blog.Post" %>
<%
  Post p = (Post) request.getAttribute("post");
  if (p == null) { response.sendRedirect("posts"); return; }
%>
<!doctype html>
<html>
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Edit — TheNote</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="style.css"></head>
<body>
<nav class="tn-nav"><div class="tn-brand">TheNote</div></nav>
<main class="container">
  <h2>Edit</h2>
  <form method="post" action="edit">
    <input type="hidden" name="id" value="<%=p.getId()%>">
    <div class="form-group"><label>Title</label>
      <input name="title" value="<%=p.getTitle()%>" class="form-control" required maxlength="255"></div>
    <div class="form-group"><label>Content</label>
      <textarea name="content" rows="8" class="form-control" required><%=p.getContent()%></textarea></div>
    <button class="btn btn-primary">Save</button>
    <a href="post?id=<%=p.getId()%>" class="btn btn-link">Cancel</a>
  </form>
</main>
</body>
</html>
