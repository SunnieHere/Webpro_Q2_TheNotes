package com.blog;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
public class ListPostsServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override public void init() throws ServletException {
        super.init();
        try {
            String dbRealPath = getServletContext().getRealPath("/blog.db");
            DBUtil.init(dbRealPath);
            dao.createTableIfNotExists();
        } catch (Exception e) { throw new ServletException(e); }
    }
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String q = req.getParameter("q");
        try {
            List<Post> posts = dao.getAllPosts(q);
            req.setAttribute("posts", posts);
            req.getRequestDispatcher("posts.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException(e); }
    }
}
