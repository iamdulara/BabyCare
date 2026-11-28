package com.babycare.controller;

import com.babycare.dao.*;
import com.babycare.model.*;
import com.babycare.util.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/user/event")
public class EventServlet extends HttpServlet {

    private final EventDAO dao = new EventDAO();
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
            if ("new".equals(action)) {
                req.setAttribute("event", new Event());
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/event-form.jsp").forward(req, res);
                return;
            }
            if ("edit".equals(action)) {
                Event e = dao.findOwned(req.getParameter("id"), u);
                if (e == null) { res.sendError(403, "Access denied"); return; }
                req.setAttribute("event", e);
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/event-form.jsp").forward(req, res);
                return;
            }
            String cid = req.getParameter("childId");
            if (!Validator.blank(cid)) {
                if (childDAO.findByIdAndUser(cid, u) == null) { res.sendError(403, "Access denied"); return; }
                req.setAttribute("events", dao.findByChild(cid));
            } else {
                req.setAttribute("events", dao.findByUser(u));
            }
            req.setAttribute("children", childDAO.findByUser(u));
            req.setAttribute("selectedChild", cid);
            req.getRequestDispatcher("/user/event-list.jsp").forward(req, res);
        } catch (Exception e) {
            log("Event read failed", e);
            throw new ServletException("Could not load event records.", e);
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
                int n = dao.delete(req.getParameter("id"), u);
                res.sendRedirect(ctx + "/user/event?action=list&msg="
                        + (n > 0 ? "Event+record+deleted." : "Record+not+found."));
                return;
            }
            boolean upd = "update".equals(action);
            Event e = new Event();
            e.setEventId(req.getParameter("eventId"));
            e.setChildId(req.getParameter("childId"));
            e.setEventName(Validator.trim(req.getParameter("eventName")));
            e.setEventType(req.getParameter("eventType"));
            e.setEventPlace(Validator.trim(req.getParameter("eventPlace")));
            e.setEventOrganizer(Validator.trim(req.getParameter("eventOrganizer")));

            Integer guests = Validator.nonNegativeInt(Validator.nz(req.getParameter("noOfGuest")));
            String err = (guests == null)
                    ? "Number of guests must be a whole number (0 or more)."
                    : validate(e, u);
            if (err == null) e.setNoOfGuest(guests);

            if (err != null) {
                req.setAttribute("error", err);
                req.setAttribute("event", e);
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/event-form.jsp").forward(req, res);
                return;
            }
            if (upd) {
                if (dao.findOwned(e.getEventId(), u) == null) { res.sendError(403, "Access denied"); return; }
                dao.update(e, u);
                res.sendRedirect(ctx + "/user/event?action=list&msg=Event+details+updated.");
            } else {
                e.setEventId(IdGenerator.next("EV"));
                dao.insert(e);
                res.sendRedirect(ctx + "/user/event?action=list&msg=Event+added+successfully.");
            }
        } catch (Exception ex) {
            log("Event write failed", ex);
            res.sendRedirect(ctx + "/user/event?action=list&err=Could+not+save+event+record.");
        }
    }

    private String validate(Event e, String u) throws Exception {
        if (Validator.blank(e.getChildId())) return "Please select a child.";
        if (childDAO.findByIdAndUser(e.getChildId(), u) == null) return "Invalid child selected.";
        if (Validator.blank(e.getEventName())) return "Event name is required.";
        if (!Validator.len(e.getEventName(), 100)) return "Event name must be within 100 characters.";
        if (Validator.blank(e.getEventType())) return "Please select event type.";
        if (Validator.blank(e.getEventPlace())) return "Event place is required.";
        if (!Validator.len(e.getEventPlace(), 100)) return "Event place must be within 100 characters.";
        if (Validator.blank(e.getEventOrganizer())) return "Event organizer is required.";
        if (!Validator.len(e.getEventOrganizer(), 100)) return "Organizer name must be within 100 characters.";
        return null;
    }
}