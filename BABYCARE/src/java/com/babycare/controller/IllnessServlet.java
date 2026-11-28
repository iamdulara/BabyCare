package com.babycare.controller;

import com.babycare.dao.ChildDAO;
import com.babycare.dao.IllnessDAO;
import com.babycare.model.*;
import com.babycare.util.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/user/illness")
public class IllnessServlet extends HttpServlet {

    private final IllnessDAO illDAO = new IllnessDAO();
    private final ChildDAO childDAO = new ChildDAO();

    private String uid(HttpServletRequest r) {
        return ((User) r.getSession().getAttribute("loginUser")).getUserId();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        String u = uid(req);
        try {
            switch (action) {
                case "new":
                    req.setAttribute("children", childDAO.findByUser(u));
                    req.setAttribute("illness", new Illness());
                    req.getRequestDispatcher("/user/illness-form.jsp").forward(req, res);
                    return;
                case "edit": {
                    Illness i = illDAO.findOwned(req.getParameter("id"), u);
                    if (i == null) { res.sendError(403, "Access denied"); return; }
                    req.setAttribute("children", childDAO.findByUser(u));
                    req.setAttribute("illness", i);
                    req.getRequestDispatcher("/user/illness-form.jsp").forward(req, res);
                    return;
                }
                default: {
                    String cid = req.getParameter("childId");
                    if (!Validator.blank(cid)) {
                        if (childDAO.findByIdAndUser(cid, u) == null) {
                            res.sendError(403, "Access denied"); return;
                        }
                        req.setAttribute("illnessList", illDAO.findByChild(cid));
                    } else {
                        req.setAttribute("illnessList", illDAO.findByUser(u));
                    }
                    req.setAttribute("children", childDAO.findByUser(u));
                    req.setAttribute("selectedChild", cid);
                    req.getRequestDispatcher("/user/illness-list.jsp").forward(req, res);
                }
            }
        } catch (Exception e) {
            log("Illness read failed", e);
            throw new ServletException("Could not load illness records.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String u = uid(req);
        String ctx = req.getContextPath();
        try {
            if ("delete".equals(action)) {
                int n = illDAO.delete(req.getParameter("id"), u);
                res.sendRedirect(ctx + "/user/illness?action=list&msg="
                        + (n > 0 ? "Illness+record+deleted." : "Record+not+found."));
                return;
            }
            boolean isUpdate = "update".equals(action);
            Illness i = new Illness();
            i.setAppointmentId(req.getParameter("appointmentId"));
            i.setChildId(req.getParameter("childId"));
            i.setIllnessName(Validator.trim(req.getParameter("illnessName")));
            i.setDoctorName(Validator.trim(req.getParameter("doctorName")));
            i.setHospitalName(Validator.trim(req.getParameter("hospitalName")));
            i.setTreatmentPlace(Validator.trim(req.getParameter("treatmentPlace")));
            i.setIllnessDate(Validator.pastDate(Validator.nz(req.getParameter("illnessDate"))));
            i.setTreatmentDate(Validator.anyDate(Validator.nz(req.getParameter("treatmentDate"))));

            String err = validate(i, u);
            if (err != null) {
                req.setAttribute("error", err);
                req.setAttribute("illness", i);
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/illness-form.jsp").forward(req, res);
                return;
            }
            if (isUpdate) {
                if (illDAO.findOwned(i.getAppointmentId(), u) == null) {
                    res.sendError(403, "Access denied"); return;
                }
                illDAO.update(i, u);
                res.sendRedirect(ctx + "/user/illness?action=list&msg=Illness+record+updated.");
            } else {
                i.setAppointmentId(IdGenerator.next("AP"));
                illDAO.insert(i);
                res.sendRedirect(ctx + "/user/illness?action=list&msg=Illness+record+added.");
            }
        } catch (Exception e) {
            log("Illness write failed", e);
            res.sendRedirect(ctx + "/user/illness?action=list&err=Could+not+save+illness+record.");
        }
    }

    private String validate(Illness i, String u) throws Exception {
        if (Validator.blank(i.getChildId()))    return "Please select a child.";
        if (childDAO.findByIdAndUser(i.getChildId(), u) == null) return "Invalid child selected.";
        if (Validator.blank(i.getIllnessName()))return "Illness name is required.";
        if (!Validator.len(i.getIllnessName(), 100)) return "Illness name too long (max 100).";
        if (Validator.blank(i.getDoctorName())) return "Doctor name is required.";
        if (Validator.blank(i.getHospitalName()))return "Hospital name is required.";
        if (i.getIllnessDate() == null)         return "Enter a valid illness date (not future).";
        if (i.getTreatmentDate() == null)       return "Enter a valid treatment date.";
        if (i.getTreatmentDate().isBefore(i.getIllnessDate()))
            return "Treatment date cannot be before illness date.";
        if (Validator.blank(i.getTreatmentPlace())) return "Treatment place is required.";
        return null;
    }
}