package com.babycare.controller;

import com.babycare.dao.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/** Admin-only listing of registered accounts, protected by AdminFilter. */
@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            req.setAttribute("users", userDAO.findAllSafe());
            req.getRequestDispatcher("/admin/user-list.jsp").forward(req, res);
        } catch (Exception e) {
            log("Admin user list load failed", e);
            throw new ServletException("Could not load registered users.", e);
        }
    }
}
