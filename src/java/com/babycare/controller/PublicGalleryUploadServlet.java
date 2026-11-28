package com.babycare.controller;

import com.babycare.dao.PublicGalleryDAO;
import com.babycare.util.CsrfUtil;
import com.babycare.util.GalleryStorageUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import javax.imageio.ImageIO;
import javax.imageio.ImageReader;
import javax.imageio.stream.ImageInputStream;
import java.util.Iterator;

@WebServlet("/admin/public-gallery-upload")
@MultipartConfig(fileSizeThreshold=1024*1024, maxFileSize=5*1024*1024, maxRequestSize=6*1024*1024)
public class PublicGalleryUploadServlet extends HttpServlet {
    private final PublicGalleryDAO dao = new PublicGalleryDAO();
    private static final long MAX_BYTES = 5L * 1024L * 1024L;

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String ctx = req.getContextPath();
        HttpSession session = req.getSession(false);
        String submittedToken = readPartText(req.getPart("csrfToken"));
        if (session == null || !CsrfUtil.isValid(session, submittedToken)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid or missing CSRF token"); return;
        }
        String title = readPartText(req.getPart("title"));
        String caption = readPartText(req.getPart("caption"));
        if (title == null || title.trim().isEmpty() || title.trim().length() > 150) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Title is required (maximum 150 characters)"); return;
        }
        Part imagePart = req.getPart("photo");
        if (imagePart == null || imagePart.getSize() <= 0 || imagePart.getSize() > MAX_BYTES) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Select an image up to 5 MB"); return;
        }
        String extension = detectImageExtension(imagePart);
        if (extension == null) { res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Only valid JPEG or PNG images are accepted"); return; }

        File dir = GalleryStorageUtil.getGalleryDir("public-gallery");
        String fileName = UUID.randomUUID().toString() + extension;
        File saved = new File(dir, fileName);
        try (InputStream in = imagePart.getInputStream()) {
            java.nio.file.Files.copy(in, saved.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        }
        String relativePath = "public-gallery/" + fileName;
        try {
            int id = dao.insert(relativePath, title.trim(), caption == null ? "" : caption.trim());
            if (id < 1) { saved.delete(); throw new ServletException("Could not save gallery image record."); }
            res.sendRedirect(ctx + "/admin/public-gallery?uploaded=1");
        } catch (java.sql.SQLException ex) {
            if (saved.exists()) saved.delete();
            throw new ServletException("Public gallery upload failed while saving database record.", ex);
        }
    }

    private String readPartText(Part part) throws IOException {
        if (part == null) return null;
        try (InputStream in = part.getInputStream()) {
            java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
            byte[] buffer = new byte[1024]; int n;
            while ((n = in.read(buffer)) != -1) out.write(buffer, 0, n);
            return new String(out.toByteArray(), StandardCharsets.UTF_8);
        }
    }

    private String detectImageExtension(Part part) throws IOException {
        try (InputStream in = part.getInputStream(); ImageInputStream imageIn = ImageIO.createImageInputStream(in)) {
            if (imageIn == null) return null;
            Iterator<ImageReader> readers = ImageIO.getImageReaders(imageIn);
            if (!readers.hasNext()) return null;
            ImageReader reader = readers.next();
            try {
                reader.setInput(imageIn, true, true);
                String format = reader.getFormatName().toLowerCase(java.util.Locale.ROOT);
                if ("jpeg".equals(format) || "jpg".equals(format)) return ".jpg";
                if ("png".equals(format)) return ".png";
                return null;
            } finally { reader.dispose(); }
        }
    }
}
