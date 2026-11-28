package com.babycare.controller;
import com.babycare.util.CsrfUtil;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
 @Override protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException {
  HttpSession s=req.getSession(false);
  if(s==null || !CsrfUtil.isValid(s,req.getParameter("csrfToken"))){res.sendError(403,"Invalid CSRF token");return;}
  s.invalidate(); res.sendRedirect(req.getContextPath()+"/root/login.jsp?msg=You+have+been+logged+out.");
 }
 @Override protected void doGet(HttpServletRequest req,HttpServletResponse res)throws IOException {res.sendError(405);}
}
