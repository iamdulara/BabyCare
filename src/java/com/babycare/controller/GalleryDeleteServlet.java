package com.babycare.controller;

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

@WebServlet("/user/gallery-delete")
public class GalleryDeleteServlet extends HttpServlet {

    private final GalleryDAO galleryDAO = new GalleryDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User loginUser = (User) session.getAttribute("loginUser");

        if (loginUser == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String userId = loginUser.getUserId();
        String tabId = request.getParameter("tabId");
        String galleryIdParam = request.getParameter("galleryId");

        if (galleryIdParam == null || galleryIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath()
                    + "/user/gallery?error=invalid");
            return;
        }

        try {
            int galleryId = Integer.parseInt(galleryIdParam);

            boolean deleted = galleryDAO.delete(galleryId, userId);

            if (deleted) {
                response.sendRedirect(request.getContextPath()
                        + "/user/gallery?success=delete");
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/user/gallery?error=notfound");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/user/gallery?error=invalid");

        } catch (SQLException e) {
            throw new ServletException("Gallery photo deletion failed.", e);
        }
    }
}