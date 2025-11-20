package com.blog;
import javax.servlet.ServletException; import javax.servlet.http.*; import java.io.IOException;
public class DeleteAllServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try{ dao.deleteAll(); } catch(Exception e){ throw new ServletException(e); } resp.sendRedirect("posts");
    }
}
