
package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.PasswordUtil;
import com.babycare.util.Validator;
import com.babycare.util.CsrfUtil;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null ||
                !(session.getAttribute("loginUser") instanceof User)) {

            res.sendRedirect(req.getContextPath()
                    + "/root/login.jsp?err=Please+login+first");
            return;
        }

        // Verify CSRF security token
        if (!CsrfUtil.isValid(session, req.getParameter("csrfToken"))) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Invalid security token. Please reload the page.");
            return;
        }

        User u = (User) session.getAttribute("loginUser");

        String view = u.isAdmin()
                ? "/admin/change-password.jsp"
                : "/user/change-password.jsp";

        String old = req.getParameter("oldPassword");
        String nw = req.getParameter("newPassword");
        String cf = req.getParameter("confirmPassword");

        try {

            User dbUser = dao.findById(u.getUserId());

            String error = null;

            if (dbUser == null) {
                error = "User account not found.";
            } else if (Validator.blank(old)
                    || !PasswordUtil.verify(old, dbUser.getPassword())) {
                error = "Old password is incorrect.";
            } else if (!Validator.password(nw)) {
                error = "Password: min 8 chars, 1 uppercase, 1 lowercase, 1 digit.";
            } else if (!nw.equals(cf)) {
                error = "New passwords do not match.";
            } else if (nw.equals(old)) {
                error = "New password must be different from old password.";
            }

            if (error != null) {
                req.setAttribute("error", error);
                req.getRequestDispatcher(view).forward(req, res);
                return;
            }

            String hash = PasswordUtil.hash(nw);

            int updated = dao.updatePassword(u.getUserId(), hash);

            if (updated != 1) {
                req.setAttribute("error",
                        "Password could not be updated. Please try again.");
            } else {
                req.setAttribute("success",
                        "Password changed successfully.");
            }

        } catch (Exception e) {
            log("Change password failed", e);
            req.setAttribute("error",
                    "Could not change password. Try again.");
        }

        req.getRequestDispatcher(view).forward(req, res);
    }
}
