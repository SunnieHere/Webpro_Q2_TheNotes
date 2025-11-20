package com.blog;
import javax.servlet.ServletException; import javax.servlet.http.*; import java.io.IOException;
public class DeletePostServlet extends HttpServlet {
    private PostDAO dao = new PostDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sid=req.getParameter("id"); if(sid!=null){ try{ int id=Integer.parseInt(sid); dao.deletePost(id); } catch(Exception e){ throw new ServletException(e); } } resp.sendRedirect("posts");
    }
}
