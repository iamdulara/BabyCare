
package com.babycare.controller;

import com.babycare.dao.QueryDAO;
import com.babycare.model.Query;
import com.babycare.model.User;
import com.babycare.util.*;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.util.Locale;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet({
    "/user/query",
    "/admin/query",
    "/attachment/*"
})
@MultipartConfig(
    maxFileSize = 3145728,
    maxRequestSize = 6291456
)
public class QueryServlet extends HttpServlet {

    private final QueryDAO dao = new QueryDAO();

    private static final Path UPLOAD_DIR =
            Paths.get("C:\\BabyCareUploads");

    private User user(HttpServletRequest r) {
        return (User) r.getSession().getAttribute("loginUser");
    }

    // ---------- GET ----------
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        // Attachment viewing route
        if ("/attachment".equals(req.getServletPath())) {
            viewAttachment(req, res);
            return;
        }

        User u = user(req);

        if (u == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            if (u.isAdmin()) {

                String filter = req.getParameter("filter");

                req.setAttribute("queries", dao.findAll(filter));
                req.setAttribute("filter", filter);
                req.setAttribute("pendingCount", dao.countPending());

                req.getRequestDispatcher(
                        "/admin/query-list.jsp"
                ).forward(req, res);

            } else {

                req.setAttribute(
                        "queries",
                        dao.findByUser(u.getUserId())
                );

                req.getRequestDispatcher(
                        "/user/query.jsp"
                ).forward(req, res);
            }

        } catch (Exception e) {
            log("Query read failed", e);
            throw new ServletException(
                    "Could not load queries.", e
            );
        }
    }

    // ---------- POST ----------
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        // Validate CSRF correctly for both regular form posts and multipart posts.
        javax.servlet.http.HttpSession csrfSession = req.getSession(false);
        String csrfSubmitted = req.getParameter("csrfToken");
        String contentType = req.getContentType();
        boolean multipartRequest = contentType != null
                && contentType.toLowerCase(java.util.Locale.ROOT).startsWith("multipart/");
        if (multipartRequest) {
            javax.servlet.http.Part csrfPart = req.getPart("csrfToken");
            if (csrfPart != null) {
                try (java.io.InputStream tokenIn = csrfPart.getInputStream();
                     java.io.ByteArrayOutputStream tokenBytes = new java.io.ByteArrayOutputStream()) {
                    byte[] buffer = new byte[1024];
                    int len;
                    while ((len = tokenIn.read(buffer)) != -1) tokenBytes.write(buffer, 0, len);
                    csrfSubmitted = new String(tokenBytes.toByteArray(), java.nio.charset.StandardCharsets.UTF_8);
                }
            }
        }
        if (csrfSession == null || !com.babycare.util.CsrfUtil.isValid(csrfSession, csrfSubmitted)) {
            res.sendError(403, "Invalid or missing CSRF token");
            return;
        }

        User u = user(req);

        if (u == null) {
            res.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String action = req.getParameter("action");
        String ctx = req.getContextPath();

        try {

            // ---------- ADMIN : RESPONSE / DELETE ----------
            if (u.isAdmin()) {

                String qid = req.getParameter("queryId");
                if (qid == null || qid.trim().isEmpty()) {
                    qid = req.getParameter("id");
                }
                if (qid == null || qid.trim().isEmpty()) {
                    res.sendError(400, "Missing query ID");
                    return;
                }

                // Admin delete
                if ("delete".equals(action) || "deleteAdmin".equals(action)) {
                    int deleted = dao.deleteAdmin(qid);
                    res.sendRedirect(ctx + "/admin/query?msg="
                            + (deleted > 0 ? "Query+deleted+successfully." : "Query+not+found."));
                    return;
                }

                // Admin response
                if ("respond".equals(action)) {
                    String response = Validator.trim(req.getParameter("response"));
                    if (Validator.blank(response)) {
                        res.sendRedirect(ctx + "/admin/query?err=Response+cannot+be+empty.");
                        return;
                    }

                    Query q = dao.findById(qid);
                    if (q == null) {
                        res.sendError(404, "Query not found");
                        return;
                    }

                    int updated = dao.respond(qid, response);
                    if (updated <= 0) {
                        res.sendRedirect(ctx + "/admin/query?err=Response+could+not+be+saved.");
                        return;
                    }

                    try {
                        MailUtil.send(
                                q.getEmail(),
                                "Baby Care - Response to your query [" + qid + "]",
                                "Dear " + q.getUserName()
                                + ",\n\nSubject: " + q.getSubject()
                                + "\n\nAdministrator response:\n" + response
                                + "\n\nRegards,\nBaby Care Team"
                        );
                    } catch (Exception mail) {
                        log("Response mail failed", mail);
                    }

                    res.sendRedirect(ctx + "/admin/query?msg=Response+saved+successfully.");
                    return;
                }

                res.sendError(400, "Invalid action");
                return;
            }

            // ---------- USER : DELETE OWN QUERY ----------
            if ("delete".equals(action)) {

                int n = dao.delete(
                        req.getParameter("id"),
                        u.getUserId()
                );

                res.sendRedirect(
                        ctx + "/user/query?msg="
                        + (n > 0
                        ? "Query+deleted."
                        : "Query+not+found.")
                );
                return;
            }

            // ---------- USER : NEW QUERY ----------
            Query q = new Query();

            q.setUserId(u.getUserId());

            q.setEmail(
                    Validator.trim(req.getParameter("email"))
            );

            q.setContact(
                    Validator.trim(req.getParameter("contact"))
            );

            q.setSubject(
                    Validator.trim(req.getParameter("subject"))
            );

            q.setMessage(
                    Validator.trim(req.getParameter("message"))
            );

            q.setQueryDate(LocalDate.now());

            String err = null;

            if (!Validator.email(q.getEmail()))
                err = "Please enter a valid email address.";

            else if (!Validator.mobile(q.getContact()))
                err = "Enter a valid 10-digit contact number.";

            else if (Validator.blank(q.getSubject()))
                err = "Please select the type of query.";

            else if (!Validator.len(q.getSubject(), 100))
                err = "Subject must be within 100 characters.";

            else if (Validator.blank(q.getMessage()))
                err = "Message is required.";

            else if (q.getMessage().length() > 500)
                err = "Message must be within 500 characters.";

            if (err != null) {

                req.setAttribute("error", err);
                req.setAttribute("draft", q);

                req.setAttribute(
                        "queries",
                        dao.findByUser(u.getUserId())
                );

                req.getRequestDispatcher(
                        "/user/query.jsp"
                ).forward(req, res);

                return;
            }

            q.setQueryId(IdGenerator.next("QR"));

            q.setAttachment(saveAttachment(req));

            dao.insert(q);

            res.sendRedirect(
                    ctx + "/user/query?msg=Query+submitted.+Tracking+ID:+"
                    + q.getQueryId()
            );

        } catch (Exception e) {

            log("Query write failed", e);

            res.sendRedirect(
                    ctx
                    + (u.isAdmin()
                    ? "/admin/query"
                    : "/user/query")
                    + "?err=Could+not+process+your+request."
            );
        }
    }

    // ---------- SAVE ATTACHMENT ----------
    private String saveAttachment(HttpServletRequest req)
            throws IOException, ServletException {

        Part p = req.getPart("attachment");

        if (p == null || p.getSize() == 0) {
            return null;
        }

        String submittedName = p.getSubmittedFileName();

        if (submittedName == null || submittedName.trim().isEmpty()) {
            throw new ServletException(
                    "Invalid attachment filename."
            );
        }

        String name = Paths.get(submittedName)
                .getFileName()
                .toString();

        int dot = name.lastIndexOf('.');

        String ext = dot < 0
                ? ""
                : name.substring(dot).toLowerCase(Locale.ROOT);

        if (!ext.matches("\\.(jpg|jpeg|png|gif|pdf)")) {
            throw new ServletException(
                    "Only JPG / PNG / GIF / PDF attachments are allowed."
            );
        }

        Files.createDirectories(UPLOAD_DIR);

        String fileName = IdGenerator.next("AT") + ext;

        Path target = UPLOAD_DIR.resolve(fileName);

        try (InputStream input = p.getInputStream()) {
            Files.copy(
                    input,
                    target,
                    StandardCopyOption.REPLACE_EXISTING
            );
        }

        return fileName;
    }

    // ---------- VIEW ATTACHMENT ----------
    private void viewAttachment(HttpServletRequest req,
                                HttpServletResponse res)
            throws IOException, ServletException {

        User u = user(req);

        if (u == null) {
            res.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String pathInfo = req.getPathInfo();

        if (pathInfo == null || pathInfo.length() <= 1) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        String queryId = pathInfo.substring(1);

        try {
            Query q = dao.findById(queryId);

            if (q == null) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            // Parent can access only their own query attachment.
            if (!u.isAdmin()
                    && !u.getUserId().equals(q.getUserId())) {

                res.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            String storedName = q.getAttachment();

            if (storedName == null || storedName.trim().isEmpty()) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            // Use only the filename, never a database-supplied path.
            String fileName = Paths.get(storedName)
                    .getFileName()
                    .toString();

            if (!fileName.matches(
                    "AT[A-Za-z0-9_-]*\\.(jpg|jpeg|png|gif|pdf)"
            )) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            Path file = UPLOAD_DIR.resolve(fileName).normalize();

            if (!file.startsWith(UPLOAD_DIR)
                    || !Files.isRegularFile(file)) {

                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            String ext = fileName.substring(
                    fileName.lastIndexOf('.') + 1
            ).toLowerCase(Locale.ROOT);

            String contentType;

            switch (ext) {
                case "jpg":
                case "jpeg":
                    contentType = "image/jpeg";
                    break;

                case "png":
                    contentType = "image/png";
                    break;

                case "gif":
                    contentType = "image/gif";
                    break;

                case "pdf":
                    contentType = "application/pdf";
                    break;

                default:
                    res.sendError(HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE);
                    return;
            }

            res.setContentType(contentType);
            res.setHeader("X-Content-Type-Options", "nosniff");
            res.setHeader("Cache-Control", "private, no-store");
            res.setHeader(
                    "Content-Disposition",
                    "inline; filename=\"" + fileName + "\""
            );

            res.setContentLengthLong(Files.size(file));

            try (InputStream input = Files.newInputStream(file);
                 java.io.OutputStream output = res.getOutputStream()) {

                byte[] buffer = new byte[8192];
                int bytesRead;

                while ((bytesRead = input.read(buffer)) != -1) {
                    output.write(buffer, 0, bytesRead);
                }

                output.flush();
            }

        } catch (Exception e) {
            log("Attachment viewing failed", e);

            if (!res.isCommitted()) {
                res.sendError(
                        HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Could not open attachment."
                );
            }
        }
    }
}
