
package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.IllnessDAO;
import com.babycare.dao.FriendDAO;
import com.babycare.dao.EventDAO;
import com.babycare.dao.UserDAO;
import com.babycare.model.Child;
import com.babycare.model.User;
import com.babycare.util.CsrfUtil;
import com.babycare.util.Validator;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/child")
public class AdminChildServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illnessDAO = new IllnessDAO();
    private final FriendDAO friendDAO = new FriendDAO();
    private final EventDAO eventDAO = new EventDAO();
    private final UserDAO userDAO = new UserDAO();

    private User getAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);

        if (session == null) {
            return null;
        }

        Object obj = session.getAttribute("loginUser");

        if (!(obj instanceof User)) {
            return null;
        }

        User user = (User) obj;

        return user.isAdmin() ? user : null;
    }

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        User admin = getAdmin(req);

        if (admin == null) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Administrator access required.");
            return;
        }

        HttpSession session = req.getSession(false);
        req.setAttribute("csrfToken",
                CsrfUtil.getToken(session));

        String action = req.getParameter("action");

        if (action == null || action.trim().isEmpty()) {
            action = "list";
        }

        try {
            switch (action) {

                case "view":
                    showChildDetails(req, res);
                    return;

                case "edit":
                    showEditForm(req, res);
                    return;

                default:
                    showChildList(req, res);
                    return;
            }

        } catch (Exception e) {
            log("Admin child request failed.", e);

            throw new ServletException(
                    "Unable to process child information.", e);
        }
    }

    private void showChildList(HttpServletRequest req,
            HttpServletResponse res)
            throws Exception {

        String key = req.getParameter("q");

        List<Child> children;

        if (Validator.blank(key)) {
            children = childDAO.findAll("");
        } else {
            children = childDAO.findAll(key.trim());
        }

        req.setAttribute("children", children);
        req.setAttribute("q", key);

        req.getRequestDispatcher(
                "/admin/child-list.jsp").forward(req, res);
    }

    private void showChildDetails(HttpServletRequest req,
            HttpServletResponse res)
            throws Exception {

        String id = req.getParameter("id");

        if (Validator.blank(id)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Child ID is required.");
            return;
        }

        Child child = childDAO.findById(id);

        if (child == null) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND,
                    "Child record not found.");
            return;
        }

        User parent = userDAO.findById(child.getUserId());

        req.setAttribute("child", child);
        req.setAttribute("parent", parent);

        req.setAttribute("illnessList",
                illnessDAO.findByChild(child.getChildId()));

        req.setAttribute("friends",
                friendDAO.findByChild(child.getChildId()));

        req.setAttribute("events",
                eventDAO.findByChild(child.getChildId()));

        req.getRequestDispatcher(
                "/admin/child-detail.jsp").forward(req, res);
    }

    private void showEditForm(HttpServletRequest req,
            HttpServletResponse res)
            throws Exception {

        String id = req.getParameter("id");

        if (Validator.blank(id)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Child ID is required.");
            return;
        }

        Child child = childDAO.findById(id);

        if (child == null) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND,
                    "Child record not found.");
            return;
        }

        req.setAttribute("child", child);

        req.getRequestDispatcher(
                "/admin/child-form.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        User admin = getAdmin(req);

        if (admin == null) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Administrator access required.");
            return;
        }

        HttpSession session = req.getSession(false);

        if (!CsrfUtil.isValid(session,
                req.getParameter("csrfToken"))) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Invalid security token. Reload the page and try again.");
            return;
        }

        String action = req.getParameter("action");
        String context = req.getContextPath();

        try {

            if ("delete".equals(action)) {
                deleteChild(req, res, admin, context);
                return;
            }

            if ("update".equals(action)) {
                updateChild(req, res, admin, context);
                return;
            }

            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action.");

        } catch (Exception e) {
            log("Admin child update failed.", e);

            throw new ServletException(
                    "Unable to save child information.", e);
        }
    }

    private void deleteChild(HttpServletRequest req,
            HttpServletResponse res,
            User admin,
            String context)
            throws Exception {

        String childId = req.getParameter("id");
        String reason = req.getParameter("reason");

        if (Validator.blank(childId)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Child ID is required.");
            return;
        }

        if (Validator.blank(reason)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Deletion reason is mandatory.");
            return;
        }

        reason = reason.trim();

        if (reason.length() > 500) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Deletion reason cannot exceed 500 characters.");
            return;
        }

        int deleted = childDAO.softDelete(
                childId,
                admin.getUserId(),
                reason
        );

        if (deleted == 1) {
            res.sendRedirect(context
                    + "/admin/child?msg=Child+record+deactivated+successfully.");
        } else {
            res.sendRedirect(context
                    + "/admin/child?err=Child+record+not+found+or+already+inactive.");
        }
    }

    private void updateChild(HttpServletRequest req,
            HttpServletResponse res,
            User admin,
            String context)
            throws Exception {

        String childId = req.getParameter("childId");
        String reason = req.getParameter("reason");

        if (Validator.blank(childId)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Child ID is required.");
            return;
        }

        if (Validator.blank(reason)) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Reason for editing is mandatory.");
            return;
        }

        reason = reason.trim();

        if (reason.length() > 500) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Reason cannot exceed 500 characters.");
            return;
        }

        Child old = childDAO.findById(childId);

        if (old == null) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND,
                    "Child record not found.");
            return;
        }

        Child child = new Child();

        child.setChildId(childId);
        child.setUserId(old.getUserId());

        child.setFirstName(
                Validator.trim(req.getParameter("firstName")));

        child.setFatherName(
                Validator.trim(req.getParameter("fatherName")));

        child.setMotherName(
                Validator.trim(req.getParameter("motherName")));

        child.setBirthPlace(
                Validator.trim(req.getParameter("birthPlace")));

        child.setGender(
                Validator.trim(req.getParameter("gender")));

        child.setAddress(
                Validator.trim(req.getParameter("address")));

        child.setPhone(
                Validator.trim(req.getParameter("phone")));

        child.setCountry(
                Validator.trim(req.getParameter("country")));

        child.setDob(
                Validator.pastDate(
                        Validator.nz(req.getParameter("dob"))
                )
        );

        // Preserve the existing photo during Admin editing.
        child.setPhoto(old.getPhoto());

        String error = validateChild(child);

        if (error != null) {
            req.setAttribute("error", error);
            req.setAttribute("child", child);
            req.setAttribute("csrfToken",
                    CsrfUtil.getToken(req.getSession(false)));

            req.getRequestDispatcher(
                    "/admin/child-form.jsp").forward(req, res);
            return;
        }

        int updated = childDAO.updateAsAdmin(
                child,
                admin.getUserId(),
                reason
        );

        if (updated == 1) {
            res.sendRedirect(context
                    + "/admin/child?action=view&id="
                    + java.net.URLEncoder.encode(
                            childId, "UTF-8")
                    + "&msg=Child+information+updated.");
        } else {
            res.sendRedirect(context
                    + "/admin/child?err=Child+information+was+not+updated.");
        }
    }

    private String validateChild(Child child) {

        if (Validator.blank(child.getFirstName())) {
            return "Child name is required.";
        }

        if (!Validator.len(child.getFirstName(), 50)) {
            return "Child name must be within 50 characters.";
        }

        if (Validator.blank(child.getFatherName())) {
            return "Father's name is required.";
        }

        if (Validator.blank(child.getMotherName())) {
            return "Mother's name is required.";
        }

        if (Validator.blank(child.getBirthPlace())) {
            return "Birth place is required.";
        }

        if (Validator.blank(child.getGender())) {
            return "Please select gender.";
        }

        if (Validator.blank(child.getAddress())) {
            return "Address is required.";
        }

        if (!Validator.len(child.getAddress(), 255)) {
            return "Address must be within 255 characters.";
        }

        if (!Validator.mobile(child.getPhone())) {
            return "Enter a valid 10-digit contact number.";
        }

        if (child.getDob() == null) {
            return "Enter a valid date of birth.";
        }

        if (Validator.blank(child.getCountry())) {
            return "Country is required.";
        }

        return null;
    }
}
