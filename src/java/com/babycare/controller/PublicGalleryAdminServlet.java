package com.babycare.controller;

import com.babycare.dao.PublicGalleryDAO;
import com.babycare.model.PublicGalleryPhoto;
import com.babycare.model.User;
import com.babycare.util.CsrfUtil;
import java.io.File;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/public-gallery")
public class PublicGalleryAdminServlet extends HttpServlet {
    private final PublicGalleryDAO dao = new PublicGalleryDAO();

    private User getAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        Object obj = session.getAttribute("loginUser");
        if (!(obj instanceof User)) return null;
        User user = (User) obj;
        return user.isAdmin() ? user : null;
    }

    @Override protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (getAdmin(request) == null) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Administrator access required.");
            return;
        }
        HttpSession session = request.getSession(false);
        request.setAttribute("csrfToken", CsrfUtil.getToken(session));
        try {
            request.setAttribute("publicGalleryPhotos", dao.findAll());
            request.getRequestDispatcher("/admin/public-gallery.jsp").forward(request, response);
        } catch (SQLException ex) {
            log("Could not load public gallery records", ex);
            throw new ServletException("Could not load public gallery records", ex);
        }
    }

    @Override protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (getAdmin(request) == null) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Administrator access required.");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (!CsrfUtil.isValid(session, request.getParameter("csrfToken"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid or missing CSRF token.");
            return;
        }
        String action = request.getParameter("action");
        String idText = request.getParameter("id");
        try {
            if (action == null || idText == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing action or gallery ID");
                return;
            }
            int id = Integer.parseInt(idText);
            boolean changed;
            if ("publish".equals(action)) {
                changed = dao.setPublished(id, true);
            } else if ("hide".equals(action)) {
                changed = dao.setPublished(id, false);
            } else if ("saveDetails".equals(action)) {
                String title = request.getParameter("title");
                String caption = request.getParameter("caption");
                if (title == null || title.trim().isEmpty() || title.trim().length() > 150) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Title is required (maximum 150 characters)");
                    return;
                }
                changed = dao.updateDetails(id, title.trim(), caption == null ? "" : caption.trim());
            } else if ("delete".equals(action)) {
                PublicGalleryPhoto photo = dao.findById(id);
                if (photo == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Gallery record not found");
                    return;
                }
                changed = dao.delete(id);
                if (changed) deleteStoredImage(photo.getImagePath());
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
                return;
            }
            if (!changed) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Gallery record not found");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/admin/public-gallery?updated=1");
        } catch (NumberFormatException ex) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid gallery ID");
        } catch (SQLException ex) {
            log("Could not update public gallery", ex);
            throw new ServletException("Could not update public gallery", ex);
        }
    }

    private void deleteStoredImage(String imagePath) {
        if (imagePath == null) return;
        String prefix;
        if (imagePath.startsWith("public-gallery/")) {
            prefix = "public-gallery/";
        } else if (imagePath.startsWith("uploads/public-gallery/")) {
            prefix = "uploads/public-gallery/";
        } else {
            return;
        }
        String fileName = imagePath.substring(prefix.length());
        if (fileName.contains("/") || fileName.contains("\\") || fileName.equals(".") || fileName.equals("..")) return;
        File dir = com.babycare.util.GalleryStorageUtil.getGalleryDir("public-gallery");
        File file = new File(dir, fileName);
        try {
            if (file.getCanonicalFile().getParentFile().equals(dir.getCanonicalFile()) && file.exists()) file.delete();
        } catch (IOException ignored) { }
    }
}
