package com.blog;
import javax.servlet.ServletException; import javax.servlet.http.*; import java.io.IOException;
public class ViewPostServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sid = req.getParameter("id"); if (sid==null){ resp.sendRedirect("posts"); return; }
        try{ int id=Integer.parseInt(sid); Post p=dao.getPostById(id); if(p==null){ resp.sendRedirect("posts"); return; } req.setAttribute("post",p); req.getRequestDispatcher("view.jsp").forward(req,resp); } catch(Exception e){ throw new ServletException(e); }
    }
}
