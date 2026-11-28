package com.babycare.controller;

import com.babycare.dao.*;
import com.babycare.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet({"/user/home", "/admin/home"})
public class DashboardServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illDAO = new IllnessDAO();
    private final FriendDAO frndDAO = new FriendDAO();
    private final EventDAO evtDAO = new EventDAO();
    private final QueryDAO queryDAO = new QueryDAO();
    private final ProductDAO prodDAO = new ProductDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User u = (User) req.getSession().getAttribute("loginUser");
        try {
            if (u.isAdmin()) {
                req.setAttribute("totalUsers", userDAO.countAll());
                req.setAttribute("totalChildren", childDAO.countAll());
                req.setAttribute("totalProducts", prodDAO.countAll());
                req.setAttribute("totalQueries", queryDAO.countAll());
                req.setAttribute("pendingQueries", queryDAO.countPending());
                req.getRequestDispatcher("/admin/home.jsp").forward(req, res);
            } else {
                String uid = u.getUserId();
                req.setAttribute("totalChildren", childDAO.countByUser(uid));
                req.setAttribute("totalIllness", illDAO.countByUser(uid));
                req.setAttribute("totalFriends", frndDAO.countByUser(uid));
                req.setAttribute("totalEvents", evtDAO.countByUser(uid));
                req.setAttribute("totalQueries", queryDAO.countByUser(uid));
                req.getRequestDispatcher("/user/home.jsp").forward(req, res);
            }
        } catch (Exception e) {
            log("Dashboard load failed", e);
            throw new ServletException("Could not load dashboard.", e);
        }
    }
}