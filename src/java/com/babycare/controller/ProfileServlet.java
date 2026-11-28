package com.babycare.controller;

import com.babycare.dao.UserDAO;
import com.babycare.model.User;
import com.babycare.util.Validator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet({"/user/profile", "/admin/profile"})
public class ProfileServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    private String view(User u) {
        return u.isAdmin() ? "/admin/profile.jsp" : "/user/profile.jsp";
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User u = (User) req.getSession().getAttribute("loginUser");
        try {
            req.setAttribute("profile", dao.findById(u.getUserId()));
            req.getRequestDispatcher(view(u)).forward(req, res);
        } catch (Exception e) {
            log("Profile load failed", e);
            throw new ServletException("Could not load personal information.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User session = (User) req.getSession().getAttribute("loginUser");
        String page = view(session);

        User u = new User();
        u.setUserId(session.getUserId());
        u.setEmail(session.getEmail());
        u.setUsertype(session.getUsertype());
        u.setFirstName(Validator.trim(req.getParameter("firstName")));
        u.setLastName(Validator.trim(req.getParameter("lastName")));
        u.setGender(req.getParameter("gender"));
        u.setMobile(Validator.trim(req.getParameter("mobile")));
        u.setDob(Validator.pastDate(Validator.nz(req.getParameter("dob"))));

        String err = null;
        if (Validator.blank(u.getFirstName()) || Validator.blank(u.getLastName()))
            err = "First and Last name are required.";
        else if (!Validator.len(u.getFirstName(), 50) || !Validator.len(u.getLastName(), 50))
            err = "Name must be within 50 characters.";
        else if (Validator.blank(u.getGender()))   err = "Please select gender.";
        else if (!Validator.mobile(u.getMobile())) err = "Enter a valid 10-digit mobile number.";
        else if (u.getDob() == null)               err = "Enter a valid date of birth.";

        if (err != null) {
            req.setAttribute("error", err);
            req.setAttribute("profile", u);
            req.getRequestDispatcher(page).forward(req, res);
            return;
        }
        try {
            dao.updateProfile(u);
            User fresh = dao.findById(u.getUserId());
            req.getSession().setAttribute("loginUser", fresh);
            req.setAttribute("profile", fresh);
            req.setAttribute("success", "Personal information updated successfully.");
        } catch (Exception e) {
            log("Profile update failed", e);
            req.setAttribute("error", "Could not update personal information.");
            req.setAttribute("profile", u);
        }
        req.getRequestDispatcher(page).forward(req, res);
    }
}