package com.blog;
import javax.servlet.ServletException; import javax.servlet.http.*; import java.io.IOException;
public class EditPostServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sid=req.getParameter("id"); if(sid==null){ resp.sendRedirect("posts"); return; }
        try{ int id=Integer.parseInt(sid); Post p=dao.getPostById(id); if(p==null){ resp.sendRedirect("posts"); return; } req.setAttribute("post",p); req.getRequestDispatcher("edit.jsp").forward(req,resp); } catch(Exception e){ throw new ServletException(e); }
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sid=req.getParameter("id"); String title=req.getParameter("title"); String content=req.getParameter("content");
        if(sid==null||title==null||content==null){ resp.sendRedirect("posts"); return; }
        try{ int id=Integer.parseInt(sid); dao.updatePost(id,title,content); resp.sendRedirect("post?id="+id); } catch(Exception e){ throw new ServletException(e); }
    }
}
