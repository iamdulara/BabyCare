package com.babycare.controller;

import com.babycare.dao.PublicGalleryDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/** Loads published public-gallery photos for the visitor-facing page. */
@WebServlet("/root/gallery")
public class PublicGalleryServlet extends HttpServlet {
    private final PublicGalleryDAO dao = new PublicGalleryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("publicGalleryPhotos", dao.findPublished());
            request.getRequestDispatcher("/root/gallery.jsp").forward(request, response);
        } catch (SQLException ex) {
            throw new ServletException("Unable to load published gallery photos", ex);
        }
    }
}
