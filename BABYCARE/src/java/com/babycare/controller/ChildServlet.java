package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.IllnessDAO;
import com.babycare.model.Child;
import com.babycare.model.User;
import com.babycare.util.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/user/child")
@MultipartConfig(maxFileSize = 2097152, maxRequestSize = 5242880)
public class ChildServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illDAO = new IllnessDAO();

    private User getUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        Object obj = session == null ? null
                : session.getAttribute("loginUser");
        return obj instanceof User ? (User) obj : null;
    }

    private String uid(HttpServletRequest req) {
        User u = getUser(req);
        return u == null ? null : u.getUserId();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        String u = uid(req);
        if (u == null) {
            res.sendRedirect(req.getContextPath()
                    + "/root/login.jsp?err=Please+login+first");
            return;
        }

        HttpSession session = req.getSession(false);
        req.setAttribute("csrfToken", CsrfUtil.getToken(session));

        try {
            switch (action) {

                case "new":
                    req.setAttribute("child", new Child());
                    req.getRequestDispatcher(
                            "/user/child-form.jsp").forward(req, res);
                    return;

                case "edit": {
                    Child c = childDAO.findByIdAndUser(
                            req.getParameter("id"), u);
                    if (c == null) {
                        res.sendError(HttpServletResponse.SC_FORBIDDEN,
                                "Record not found / access denied");
                        return;
                    }
                    req.setAttribute("child", c);
                    req.getRequestDispatcher(
                            "/user/child-form.jsp").forward(req, res);
                    return;
                }

                case "view": {
                    Child c = childDAO.findByIdAndUser(
                            req.getParameter("id"), u);
                    if (c == null) {
                        res.sendError(HttpServletResponse.SC_FORBIDDEN,
                                "Record not found / access denied");
                        return;
                    }
                    req.setAttribute("child", c);
                    req.setAttribute("illnessList",
                            illDAO.findByChild(c.getChildId()));
                    req.getRequestDispatcher(
                            "/user/child-view.jsp").forward(req, res);
                    return;
                }

                case "history": {
                    Child c = childDAO.findByIdAndUser(
                            req.getParameter("id"), u);
                    if (c == null) {
                        res.sendError(HttpServletResponse.SC_FORBIDDEN,
                                "Record not found / access denied");
                        return;
                    }
                    req.setAttribute("child", c);
                    req.setAttribute("history",
                            childDAO.findHistoryByUser(c.getChildId(), u));
                    req.getRequestDispatcher(
                            "/user/child-history.jsp").forward(req, res);
                    return;
                }

                default: {
                    String key = req.getParameter("q");
                    req.setAttribute("children",
                            Validator.blank(key)
                            ? childDAO.findByUser(u)
                            : childDAO.search(u, key.trim()));
                    req.setAttribute("q", key);
                    req.getRequestDispatcher(
                            "/user/child-list.jsp").forward(req, res);
                }
            }

        } catch (Exception e) {
            log("Child read failed", e);
            throw new ServletException(
                    "Could not load child information.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = getUser(req);

        if (user == null) {
            res.sendRedirect(req.getContextPath()
                    + "/root/login.jsp?err=Please+login+first");
            return;
        }

        if (!CsrfUtil.isValid(session, req.getParameter("csrfToken"))) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Invalid or missing security token. Please reload the page.");
            return;
        }

        String action = req.getParameter("action");
        String u = user.getUserId();
        String ctx = req.getContextPath();

        try {
            // Parent deletion is not allowed. Only Admin can deactivate a child.
            if ("delete".equals(action)) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN,
                        "Parents are not permitted to delete child records.");
                return;
            }

            boolean isUpdate = "update".equals(action);
            if (!isUpdate && !"insert".equals(action)) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action.");
                return;
            }

            Child c = new Child();
            c.setChildId(req.getParameter("childId"));
            c.setUserId(u);
            c.setFirstName(Validator.trim(req.getParameter("firstName")));
            c.setFatherName(Validator.trim(req.getParameter("fatherName")));
            c.setMotherName(Validator.trim(req.getParameter("motherName")));
            c.setBirthPlace(Validator.trim(req.getParameter("birthPlace")));
            c.setGender(req.getParameter("gender"));
            c.setAddress(Validator.trim(req.getParameter("address")));
            c.setPhone(Validator.trim(req.getParameter("phone")));
            c.setCountry(Validator.trim(req.getParameter("country")));
            c.setDob(Validator.pastDate(Validator.nz(req.getParameter("dob"))));

            String err = validate(c);
            String reason = Validator.trim(req.getParameter("reason"));
            if (isUpdate && Validator.blank(reason)) {
                err = "Please provide a reason for editing this child record.";
            }

            if (err != null) {
                req.setAttribute("error", err);
                req.setAttribute("child", c);
                req.setAttribute("csrfToken", CsrfUtil.getToken(session));
                req.getRequestDispatcher(
                        "/user/child-form.jsp").forward(req, res);
                return;
            }

            if (isUpdate) {
                Child old = childDAO.findByIdAndUser(c.getChildId(), u);
                if (old == null) {
                    res.sendError(HttpServletResponse.SC_FORBIDDEN,
                            "Access denied");
                    return;
                }

                c.setPhoto(savePhoto(req, old.getPhoto()));
                int updated = childDAO.updateAsParent(
                        c, u, u, "Parent", reason);

                if (updated != 1) {
                    throw new ServletException(
                            "Child information was not updated.");
                }

                res.sendRedirect(ctx + "/user/child?action=view&id="
                        + c.getChildId() + "&msg=Child+information+updated.");

            } else {
                c.setChildId(IdGenerator.next("CH"));
                c.setPhoto(savePhoto(req, ""));
                int inserted = childDAO.insert(c);
                if (inserted != 1) {
                    throw new ServletException(
                            "Child information was not inserted.");
                }
                res.sendRedirect(ctx
                        + "/user/child?action=list&msg=Child+added+successfully.");
            }

        } catch (Exception e) {
            log("Child write failed", e);
            res.sendRedirect(ctx
                    + "/user/child?action=list&err=Could+not+save+record.+Check+your+input.");
        }
    }

    private String validate(Child c) {
        if (Validator.blank(c.getFirstName())) return "Child name is required.";
        if (!Validator.len(c.getFirstName(), 50)) return "Child name must be within 50 characters.";
        if (Validator.blank(c.getFatherName())) return "Father's name is required.";
        if (Validator.blank(c.getMotherName())) return "Mother's name is required.";
        if (Validator.blank(c.getBirthPlace())) return "Birth place is required.";
        if (Validator.blank(c.getGender())) return "Please select gender.";
        if (Validator.blank(c.getAddress())) return "Address is required.";
        if (!Validator.len(c.getAddress(), 255)) return "Address must be within 255 characters.";
        if (!Validator.mobile(c.getPhone())) return "Enter a valid 10-digit contact number.";
        if (c.getDob() == null) return "Enter a valid date of birth (not future).";
        if (Validator.blank(c.getCountry())) return "Country is required.";
        return null;
    }

    private String savePhoto(HttpServletRequest req, String existing)
            throws IOException, ServletException {
        Part p = req.getPart("photo");
        if (p == null || p.getSize() == 0) {
            return existing == null ? "" : existing;
        }

        String original = p.getSubmittedFileName();
        if (original == null || original.trim().isEmpty()) {
            throw new ServletException("Invalid image filename.");
        }

        String submitted = Paths.get(original).getFileName().toString();
        int dot = submitted.lastIndexOf('.');
        String ext = dot < 0 ? "" : submitted.substring(dot).toLowerCase();
        if (!ext.matches("\\.(jpg|jpeg|png|gif)")) {
            throw new ServletException(
                    "Only JPG / PNG / GIF images are allowed.");
        }

        String dir = getServletContext().getRealPath("/assets/uploads");
        if (dir == null) {
            throw new ServletException("Upload folder not available.");
        }
        Files.createDirectories(Paths.get(dir));
        String fileName = IdGenerator.next("IMG") + ext;
        p.write(dir + File.separator + fileName);
        return "assets/uploads/" + fileName;
    }
}
