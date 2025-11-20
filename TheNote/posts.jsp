<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.blog.Post" %>
<%
    List<Post> posts = (List<Post>) request.getAttribute("posts");
    String q = request.getParameter("q");
%>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>TheNote — Posts</title>
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
  <link rel="stylesheet" href="style.css">
</head>
<body>
<nav class="tn-nav">
  <div class="tn-brand">TheNote</div>
  <div class="tn-actions">
    <a class="btn btn-sm btn-outline-primary" href="create">New</a>
    <a class="btn btn-sm btn-outline-secondary ml-2" href="deleteAll" onclick="return confirm('Delete ALL posts?')">Clear</a>
  </div>
</nav>
<main class="container">
  <div class="hero">
    <h1 class="title">TheNote</h1>
    <p class="subtitle">minimal notes • crisp thoughts</p>
  </div>
  <form method="get" action="posts" class="search-form">
    <div class="input-group mb-3">
      <input name="q" value="<%= (q!=null)?q:"" %>" type="text" class="form-control" placeholder="Search title or content">
      <div class="input-group-append">
        <button class="btn btn-primary">Search</button>
      </div>
    </div>
  </form>
  <div class="posts">
    <% if (posts == null || posts.isEmpty()) { %>
      <div class="alert alert-info">No posts yet — write something new.</div>
    <% } else { %>
      <div class="row">
        <% for (Post p : posts) { %>
          <div class="col-md-6">
            <a class="card post-card" href="post?id=<%=p.getId()%>">
              <div class="card-body">
                <h5 class="card-title"><%=p.getTitle()%></h5>
                <p class="card-text"><%= (p.getContent().length()>120)? p.getContent().substring(0,120)+"...": p.getContent() %></p>
                <p class="meta"><small><%=p.getCreatedAt()%></small></p>
              </div>
            </a>
          </div>
        <% } %>
      </div>
    <% } %>
  </div>
</main>
</body>
</html>
