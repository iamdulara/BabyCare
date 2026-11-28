package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** 3 steps: send OTP -> verify OTP -> reset password. */
@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long OTP_VALID_MS = 5 * 60 * 1000L;
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "send";
        switch (action) {
            case "verify": verifyOtp(req, res); break;
            case "reset":  resetPwd(req, res);  break;
            default:       sendOtp(req, res);
        }
    }

    private void sendOtp(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String email = Validator.trim(req.getParameter("email"));
        if (!Validator.email(email)) {
            fail(req, res, "/root/forgot-password.jsp", "Enter a valid registered email.");
            return;
        }
        try {
            User u = dao.findByEmail(email.toLowerCase());
            if (u == null) {
                fail(req, res, "/root/forgot-password.jsp", "This email is not registered.");
                return;
            }
            String otp = IdGenerator.otp();
            HttpSession s = req.getSession(true);
            s.setAttribute("otpCode", otp);
            s.setAttribute("otpEmail", u.getEmail());
            s.setAttribute("otpTime", System.currentTimeMillis());
            s.removeAttribute("otpVerified");

            MailUtil.send(u.getEmail(), "Baby Care - Password Reset OTP",
                    "Dear " + u.getFullName() + ",\n\nYour OTP is: " + otp
                  + "\nIt is valid for 5 minutes.\n\nRegards,\nBaby Care Team");

            req.getRequestDispatcher("/root/verify-otp.jsp").forward(req, res);
        } catch (Exception e) {
            log("OTP send failed", e);
            fail(req, res, "/root/forgot-password.jsp",
                 "Could not send email. Check mail settings in app.properties.");
        }
    }

    private void verifyOtp(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("otpCode") == null) {
            res.sendRedirect(req.getContextPath() + "/root/forgot-password.jsp");
            return;
        }
        long age = System.currentTimeMillis() - (Long) s.getAttribute("otpTime");
        if (age > OTP_VALID_MS) {
            s.removeAttribute("otpCode");
            fail(req, res, "/root/forgot-password.jsp", "OTP expired. Please request a new one.");
            return;
        }
        if (!s.getAttribute("otpCode").equals(req.getParameter("otp"))) {
            fail(req, res, "/root/verify-otp.jsp", "Incorrect OTP. Please try again.");
            return;
        }
        s.setAttribute("otpVerified", Boolean.TRUE);
        req.getRequestDispatcher("/root/reset-password.jsp").forward(req, res);
    }

    private void resetPwd(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || !Boolean.TRUE.equals(s.getAttribute("otpVerified"))) {
            res.sendRedirect(req.getContextPath() + "/root/forgot-password.jsp");
            return;
        }
        String pw = req.getParameter("password");
        String cpw = req.getParameter("confirmPassword");
        if (!Validator.password(pw)) {
            fail(req, res, "/root/reset-password.jsp",
                 "Password: min 8 chars, 1 uppercase, 1 lowercase, 1 digit.");
            return;
        }
        if (!pw.equals(cpw)) {
            fail(req, res, "/root/reset-password.jsp", "Passwords do not match.");
            return;
        }
        try {
            User u = dao.findByEmail((String) s.getAttribute("otpEmail"));
            dao.updatePassword(u.getUserId(), PasswordUtil.hash(pw));
            s.removeAttribute("otpCode");
            s.removeAttribute("otpEmail");
            s.removeAttribute("otpTime");
            s.removeAttribute("otpVerified");
            res.sendRedirect(req.getContextPath()
                    + "/root/login.jsp?msg=Password+reset+successful.+Please+login.");
        } catch (Exception e) {
            log("Reset failed", e);
            fail(req, res, "/root/reset-password.jsp", "Could not reset password. Try again.");
        }
    }

    private void fail(HttpServletRequest rq, HttpServletResponse rs, String page, String msg)
            throws ServletException, IOException {
        rq.setAttribute("error", msg);
        rq.getRequestDispatcher(page).forward(rq, rs);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.sendRedirect(req.getContextPath() + "/root/forgot-password.jsp");
    }
}