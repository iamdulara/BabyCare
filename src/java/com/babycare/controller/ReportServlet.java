
package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.IllnessDAO;
import com.babycare.model.Child;
import com.babycare.model.Illness;
import com.babycare.model.User;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/user/reports")
public class ReportServlet extends HttpServlet {

    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illnessDAO = new IllnessDAO();

    private String userId(HttpServletRequest req) {
        User u = (User) req.getSession().getAttribute("loginUser");
        return u.getUserId();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            req.setAttribute("children", childDAO.findByUser(userId(req)));
            req.getRequestDispatcher("/user/reports.jsp")
               .forward(req, res);
        } catch (Exception e) {
            log("Report page load failed", e);
            throw new ServletException("Unable to load reports page.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String userId = userId(req);
        String childId = req.getParameter("childId");
        String reportType = req.getParameter("reportType");

        try {
            List<Child> children = childDAO.findByUser(userId);
            req.setAttribute("children", children);

            if (childId == null || childId.trim().isEmpty()) {
                req.setAttribute("error", "Please select a child.");
                req.getRequestDispatcher("/user/reports.jsp")
                   .forward(req, res);
                return;
            }

            // Ownership verification: active child must belong to this Parent.
            Child child = childDAO.findByIdAndUser(childId, userId);

            if (child == null) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN,
                              "Access denied.");
                return;
            }

            if (!"PROFILE".equals(reportType)
                    && !"HEALTH".equals(reportType)
                    && !"FULL".equals(reportType)) {
                req.setAttribute("error", "Invalid report type.");
                req.getRequestDispatcher("/user/reports.jsp")
                   .forward(req, res);
                return;
            }

            List<Illness> illnesses = illnessDAO.findByChild(childId);

            req.setAttribute("selectedChild", child);
            req.setAttribute("illnessList", illnesses);
            req.setAttribute("reportType", reportType);
            req.setAttribute("generated", Boolean.TRUE);

            req.getRequestDispatcher("/user/reports.jsp")
               .forward(req, res);

        } catch (Exception e) {
            log("Report generation failed", e);
            throw new ServletException("Unable to generate report.", e);
        }
    }
}
