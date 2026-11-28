package com.babycare.controller;

import com.babycare.util.GalleryStorageUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

/** Serves gallery images from persistent storage outside the web deployment. */
@WebServlet("/gallery-image/*")
public class GalleryImageServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String relative = request.getPathInfo();
        if (relative == null || relative.length() < 2) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        relative = relative.substring(1).replace('\\', '/');
        if (relative.contains("..") || relative.startsWith("/")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        File root = GalleryStorageUtil.getStorageRoot();
        File file = new File(root, relative);
        String canonicalRoot = root.getCanonicalPath() + File.separator;
        String canonicalFile = file.getCanonicalPath();
        if (!canonicalFile.startsWith(canonicalRoot) || !file.isFile()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        String type = Files.probeContentType(file.toPath());
        if (type == null || !type.startsWith("image/")) type = "application/octet-stream";
        response.setContentType(type);
        response.setContentLengthLong(file.length());
        response.setHeader("Cache-Control", "public, max-age=86400");
        Files.copy(file.toPath(), response.getOutputStream());
    }
}
