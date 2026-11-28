package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.GalleryDAO;
import com.babycare.model.User;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/user/gallery")
public class GalleryServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final GalleryDAO galleryDAO = new GalleryDAO();

    private String getLoggedInUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return null;

        Object loginUser = session.getAttribute("loginUser");
        if (!(loginUser instanceof User)) return null;

        return ((User) loginUser).getUserId();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        String userId = getLoggedInUserId(request);
        if (userId == null || userId.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            // Load only active children belonging to the logged-in parent.
            request.setAttribute("children", childDAO.findByUser(userId));

            // DAO filters gallery data by parent ownership and active child status.
            request.setAttribute("galleryPhotos", galleryDAO.findByUser(userId));

            request.getRequestDispatcher("/user/gallery.jsp")
                   .forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException("Unable to load parent photo gallery", ex);
        }
    }
}
