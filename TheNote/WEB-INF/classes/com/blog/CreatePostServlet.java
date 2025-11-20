package com.blog;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
public class CreatePostServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { req.getRequestDispatcher("create.jsp").forward(req, resp); }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title=req.getParameter("title"); String content=req.getParameter("content");
        if(title==null||content==null){ resp.sendRedirect("posts"); return; }
        try{ dao.createPost(title, content); resp.sendRedirect("posts"); } catch(Exception e){ throw new ServletException(e); }
    }
}
