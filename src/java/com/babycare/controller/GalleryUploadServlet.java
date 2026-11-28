package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.GalleryDAO;
import com.babycare.model.Child;
import com.babycare.model.GalleryPhoto;
import com.babycare.model.User;
import com.babycare.util.CsrfUtil;
import com.babycare.util.GalleryStorageUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/user/gallery-upload")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 6 * 1024 * 1024
)
public class GalleryUploadServlet extends HttpServlet {

    private final GalleryDAO galleryDAO = new GalleryDAO();
    private final ChildDAO childDAO = new ChildDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String ctx = request.getContextPath();
        HttpSession session = request.getSession(false);

        if (session == null || !(session.getAttribute("loginUser") instanceof User)) {
            response.sendRedirect(ctx + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loginUser");
        String userId = user.getUserId();

        if (!CsrfUtil.isValid(session, request.getParameter("csrfToken"))) {
            response.sendRedirect(ctx + "/user/gallery?error=invalid");
            return;
        }

        String childId = request.getParameter("childId");
        String caption = request.getParameter("caption");
        caption = caption == null ? "" : caption.trim();

        if (childId == null || childId.trim().isEmpty()) {
            response.sendRedirect(ctx + "/user/gallery?error=child");
            return;
        }
        if (caption.length() > 255) {
            response.sendRedirect(ctx + "/user/gallery?error=caption");
            return;
        }

        try {
            Child ownedChild = childDAO.findByIdAndUser(childId.trim(), userId);
            if (ownedChild == null) {
                response.sendRedirect(ctx + "/user/gallery?error=invalidchild");
                return;
            }

            Part photoPart = request.getPart("photo");
            if (photoPart == null || photoPart.getSize() <= 0) {
                response.sendRedirect(ctx + "/user/gallery?error=nophoto");
                return;
            }
            if (photoPart.getSize() > 5L * 1024 * 1024) {
                response.sendRedirect(ctx + "/user/gallery?error=size");
                return;
            }

            String contentType = photoPart.getContentType();
            String extension;
            if ("image/jpeg".equalsIgnoreCase(contentType)) {
                extension = ".jpg";
            } else if ("image/png".equalsIgnoreCase(contentType)) {
                extension = ".png";
            } else if ("image/webp".equalsIgnoreCase(contentType)) {
                extension = ".webp";
            } else {
                response.sendRedirect(ctx + "/user/gallery?error=type");
                return;
            }

            File uploadDir = GalleryStorageUtil.getGalleryDir("parent-gallery");

            String fileName = UUID.randomUUID().toString() + extension;
            File savedFile = new File(uploadDir, fileName);
            photoPart.write(savedFile.getAbsolutePath());

            GalleryPhoto photo = new GalleryPhoto();
            photo.setChildId(childId.trim());
            photo.setUserId(userId);
            photo.setImagePath("parent-gallery/" + fileName);
            photo.setCaption(caption);

            boolean inserted = galleryDAO.insert(photo);
            if (!inserted) {
                savedFile.delete();
                response.sendRedirect(ctx + "/user/gallery?error=invalidchild");
                return;
            }

            response.sendRedirect(ctx + "/user/gallery?success=upload");

        } catch (ServletException e) {
            throw e;
        } catch (Exception e) {
            log("Parent gallery photo upload failed", e);
            throw new ServletException("Unable to upload gallery photo.", e);
        }
    }
}
