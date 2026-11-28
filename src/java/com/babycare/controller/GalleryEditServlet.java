package com.babycare.controller;

import com.babycare.dao.GalleryDAO;
import com.babycare.model.User;
import com.babycare.util.CsrfUtil;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/user/gallery-edit")
public class GalleryEditServlet extends HttpServlet {

    private final GalleryDAO galleryDAO = new GalleryDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String ctx = request.getContextPath();
        HttpSession session = request.getSession(false);

        if (session == null || !(session.getAttribute("loginUser") instanceof User)) {
            response.sendRedirect(ctx + "/login.jsp");
            return;
        }

        if (!CsrfUtil.isValid(session, request.getParameter("csrfToken"))) {
            response.sendRedirect(ctx + "/user/gallery?error=invalid");
            return;
        }

        User user = (User) session.getAttribute("loginUser");
        String userId = user.getUserId();
        String galleryIdStr = request.getParameter("galleryId");
        String caption = request.getParameter("caption");

        if (galleryIdStr == null || caption == null) {
            response.sendRedirect(ctx + "/user/gallery?error=invalid");
            return;
        }

        caption = caption.trim();
        if (caption.length() > 255) {
            response.sendRedirect(ctx + "/user/gallery?error=caption");
            return;
        }

        try {
            int galleryId = Integer.parseInt(galleryIdStr);
            boolean updated = galleryDAO.updateCaption(galleryId, userId, caption);
            response.sendRedirect(ctx + (updated
                    ? "/user/gallery?success=edit"
                    : "/user/gallery?error=notfound"));
        } catch (NumberFormatException e) {
            response.sendRedirect(ctx + "/user/gallery?error=invalid");
        } catch (SQLException e) {
            throw new ServletException("Unable to update gallery caption.", e);
        }
    }
}
