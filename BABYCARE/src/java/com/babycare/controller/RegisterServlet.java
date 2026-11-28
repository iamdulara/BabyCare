package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.*;
import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String fn  = Validator.trim(req.getParameter("firstName"));
        String ln  = Validator.trim(req.getParameter("lastName"));
        String em  = Validator.trim(req.getParameter("email"));
        String pw  = req.getParameter("password");
        String cpw = req.getParameter("confirmPassword");
        String gn  = req.getParameter("gender");
        String mb  = Validator.trim(req.getParameter("mobile"));
        LocalDate dob = Validator.pastDate(Validator.nz(req.getParameter("dob")));

        String error = null;
        if (Validator.blank(fn) || Validator.blank(ln))   error = "First and Last name are required.";
        else if (!Validator.len(fn, 50) || !Validator.len(ln, 50)) error = "Name must be within 50 characters.";
        else if (!Validator.email(em))                    error = "Please enter a valid email address.";
        else if (!Validator.password(pw))                 error = "Password: min 8 chars, 1 uppercase, 1 lowercase, 1 digit.";
        else if (!pw.equals(cpw))                         error = "Passwords do not match.";
        else if (Validator.blank(gn))                     error = "Please select gender.";
        else if (!Validator.mobile(mb))                   error = "Enter a valid 10-digit mobile number.";
        else if (dob == null)                             error = "Enter a valid date of birth (not future).";

        if (error == null) {
            try {
                if (dao.emailExists(em.toLowerCase()))
                    error = "This email is already registered. Please login.";
            } catch (Exception e) {
                log("Register check failed", e);
                error = "Database error. Please try again.";
            }
        }
        if (error != null) {
            req.setAttribute("error", error);
            req.getRequestDispatcher("/root/signup.jsp").forward(req, res);
            return;
        }
        try {
            User u = new User();
            u.setUserId(IdGenerator.next("U"));
            u.setFirstName(fn);
            u.setLastName(ln);
            u.setEmail(em.toLowerCase());
            u.setPassword(PasswordUtil.hash(pw));
            u.setGender(gn);
            u.setMobile(mb);
            u.setDob(dob);
            u.setUsertype("Parent");
            dao.insert(u);
            res.sendRedirect(req.getContextPath()
                    + "/root/login.jsp?msg=Registration+successful.+Please+login.");
        } catch (Exception e) {
            log("Registration failed", e);
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("/root/signup.jsp").forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.sendRedirect(req.getContextPath() + "/root/signup.jsp");
    }
}