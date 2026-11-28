
package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.PasswordUtil;
import com.babycare.util.Validator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = Validator.trim(req.getParameter("email"));
        String pass = req.getParameter("password");

        if (!Validator.email(email) || Validator.blank(pass)) {
            req.setAttribute("error", "Invalid email or password.");
            req.getRequestDispatcher("/root/login.jsp").forward(req, res);
            return;
        }

        try {
            User u = dao.findByEmail(email.toLowerCase());

            if (u == null || !PasswordUtil.verify(pass, u.getPassword())) {
                req.setAttribute("error", "Invalid email or password.");
                req.getRequestDispatcher("/root/login.jsp").forward(req, res);
                return;
            }

            // Preserve the authenticated user data without password hash
            User safeUser = u.withoutPassword();

            // Invalidate previous session
            HttpSession old = req.getSession(false);
            if (old != null) {
                old.invalidate();
            }

            // Create a fresh session
            HttpSession session = req.getSession(true);
            session.setAttribute("loginUser", safeUser);
            session.setMaxInactiveInterval(30 * 60);

            String target = safeUser.isAdmin()
                    ? "/admin/home" : "/user/home";

            res.sendRedirect(req.getContextPath() + target);

        } catch (Exception e) {
            log("Login failed", e);
            req.setAttribute("error", "Server error. Please try again.");
            req.getRequestDispatcher("/root/login.jsp").forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        res.sendRedirect(req.getContextPath() + "/root/login.jsp");
    }
}
