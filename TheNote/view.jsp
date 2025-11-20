<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.blog.Post" %>
<%
  Post p = (Post) request.getAttribute("post");
  if (p == null) { response.sendRedirect("posts"); return; }
%>
<!doctype html>
<html>
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title><%=p.getTitle()%> — TheNote</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="style.css"></head>
<body>
<nav class="tn-nav"><div class="tn-brand">TheNote</div></nav>
<main class="container">
  <article class="card p-3">
    <h2><%=p.getTitle()%></h2>
    <p class="meta text-muted"><small>Created at <%=p.getCreatedAt()%></small></p>
    <div class="content"><%=p.getContent().replaceAll("\n","<br/>")%></div>
  </article>
  <div class="mt-3">
    <a href="edit?id=<%=p.getId()%>" class="btn btn-outline-primary">Edit</a>
    <a href="delete?id=<%=p.getId()%>" class="btn btn-outline-danger" onclick="return confirm('Delete this post?')">Delete</a>
    <a href="posts" class="btn btn-link">Back</a>
  </div>
</main>
</body>
</html>
