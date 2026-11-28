
package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.PasswordUtil;
import com.babycare.util.TabSessionUtil;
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

            User safeUser = u.withoutPassword();

            // Create tab-specific login identity
            String tabId = TabSessionUtil.createTabSession(req, safeUser);

            String target = safeUser.isAdmin()
                    ? "/admin/home" : "/user/home";

            res.sendRedirect(req.getContextPath()
                    + target + "?tabId=" + tabId);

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
