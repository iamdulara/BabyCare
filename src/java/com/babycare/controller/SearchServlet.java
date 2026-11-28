package com.babycare.controller;

import com.babycare.dao.*;
import com.babycare.model.User;
import com.babycare.util.Validator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet({"/user/search", "/admin/search"})
public class SearchServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illDAO = new IllnessDAO();
    private final FriendDAO frndDAO = new FriendDAO();
    private final EventDAO evtDAO = new EventDAO();
    private final ProductDAO prodDAO = new ProductDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User u = (User) req.getSession().getAttribute("loginUser");
        String key = req.getParameter("q");
        req.setAttribute("q", key);
        String page = u.isAdmin() ? "/admin/search.jsp" : "/user/search.jsp";

        if (Validator.blank(key)) {
            req.getRequestDispatcher(page).forward(req, res);
            return;
        }
        key = key.trim();
        try {
            if (u.isAdmin()) {
                req.setAttribute("children", childDAO.findAll(key));
                req.setAttribute("products", prodDAO.search(key));
                req.setAttribute("users", userDAO.search(key));
            } else {
                req.setAttribute("children", childDAO.search(u.getUserId(), key));
                req.setAttribute("illnessList", illDAO.searchByUser(u.getUserId(), key));
                req.setAttribute("friends", frndDAO.searchByUser(u.getUserId(), key));
                req.setAttribute("events", evtDAO.searchByUser(u.getUserId(), key));
                req.setAttribute("products", prodDAO.search(key));
                String me = (u.getFullName() + " " + u.getEmail() + " " + u.getMobile()).toLowerCase();
                req.setAttribute("profileMatch", me.contains(key.toLowerCase()) ? u : null);
            }
            req.getRequestDispatcher(page).forward(req, res);
        } catch (Exception e) {
            log("Search failed", e);
            throw new ServletException("Search could not be completed.", e);
        }
    }
}