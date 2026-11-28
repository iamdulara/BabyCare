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

@WebServlet("/admin/reports")
public class AdminReportServlet extends HttpServlet {
    private final ChildDAO childDAO = new ChildDAO();
    private final IllnessDAO illnessDAO = new IllnessDAO();

    private boolean isAdmin(HttpServletRequest req) {
        User u = (User) req.getSession().getAttribute("loginUser");
        return u != null && u.isAdmin();
    }

    private void loadChildren(HttpServletRequest req) throws Exception {
        req.setAttribute("children", childDAO.findAll(""));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!isAdmin(req)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        try {
            loadChildren(req);
            req.getRequestDispatcher("/admin/reports.jsp").forward(req, res);
        } catch (Exception e) {
            log("Admin report page load failed", e);
            throw new ServletException("Unable to load admin reports.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!isAdmin(req)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        req.setCharacterEncoding("UTF-8");
        String childId = req.getParameter("childId");
        String reportType = req.getParameter("reportType");
        try {
            loadChildren(req);
            if (childId == null || childId.trim().isEmpty()) {
                req.setAttribute("error", "Please select a child.");
                req.getRequestDispatcher("/admin/reports.jsp").forward(req, res);
                return;
            }
            Child child = childDAO.findById(childId);
            if (child == null) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND, "Child not found.");
                return;
            }
            if (!"PROFILE".equals(reportType) && !"HEALTH".equals(reportType)
                    && !"FULL".equals(reportType)) {
                req.setAttribute("error", "Invalid report type.");
                req.getRequestDispatcher("/admin/reports.jsp").forward(req, res);
                return;
            }
            List<Illness> illnesses = illnessDAO.findByChild(childId);
            req.setAttribute("selectedChild", child);
            req.setAttribute("illnessList", illnesses);
            req.setAttribute("reportType", reportType);
            req.setAttribute("generated", Boolean.TRUE);
            req.getRequestDispatcher("/admin/reports.jsp").forward(req, res);
        } catch (Exception e) {
            log("Admin report generation failed", e);
            throw new ServletException("Unable to generate admin report.", e);
        }
    }
}
