package com.babycare.controller;

import com.babycare.util.MailUtil;
import com.babycare.util.Validator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("adminEmail", MailUtil.adminEmail());
        req.getRequestDispatcher("/root/contact.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String email = Validator.trim(req.getParameter("email"));
        String phone = Validator.trim(req.getParameter("phone"));
        String subj  = Validator.trim(req.getParameter("subject"));
        String msg   = Validator.trim(req.getParameter("message"));

        String err = null;
        if (!Validator.email(email))        err = "Please enter a valid email address.";
        else if (!Validator.mobile(phone))  err = "Enter a valid 10-digit mobile number.";
        else if (Validator.blank(subj))     err = "Subject is required.";
        else if (!Validator.len(subj, 100)) err = "Subject must be within 100 characters.";
        else if (Validator.blank(msg))      err = "Message is required.";

        if (err == null) {
            try {
                MailUtil.send(MailUtil.adminEmail(), "[Baby Care Contact] " + subj,
                        "From : " + email + "\nPhone: " + phone + "\n\n" + msg);
                req.setAttribute("success",
                        "Thank you! Your message has been sent to the administrator.");
            } catch (Exception e) {
                log("Contact mail failed", e);
                err = "Message could not be sent right now. Please email us directly.";
            }
        }
        if (err != null) req.setAttribute("error", err);
        doGet(req, res);
    }
}