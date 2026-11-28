package com.babycare.controller;

import com.babycare.dao.*;
import com.babycare.model.*;
import com.babycare.util.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/user/friend")
public class FriendServlet extends HttpServlet {

    private final FriendDAO dao = new FriendDAO();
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
                req.setAttribute("friend", new Friend());
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/friend-form.jsp").forward(req, res);
                return;
            }
            if ("edit".equals(action)) {
                Friend f = dao.findOwned(req.getParameter("id"), u);
                if (f == null) { res.sendError(403, "Access denied"); return; }
                req.setAttribute("friend", f);
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/friend-form.jsp").forward(req, res);
                return;
            }
            String cid = req.getParameter("childId");
            if (!Validator.blank(cid)) {
                if (childDAO.findByIdAndUser(cid, u) == null) { res.sendError(403, "Access denied"); return; }
                req.setAttribute("friends", dao.findByChild(cid));
            } else {
                req.setAttribute("friends", dao.findByUser(u));
            }
            req.setAttribute("children", childDAO.findByUser(u));
            req.setAttribute("selectedChild", cid);
            req.getRequestDispatcher("/user/friend-list.jsp").forward(req, res);
        } catch (Exception e) {
            log("Friend read failed", e);
            throw new ServletException("Could not load friend records.", e);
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
                res.sendRedirect(ctx + "/user/friend?action=list&msg="
                        + (n > 0 ? "Friend+record+deleted." : "Record+not+found."));
                return;
            }
            boolean upd = "update".equals(action);
            Friend f = new Friend();
            f.setFriendId(req.getParameter("friendId"));
            f.setChildId(req.getParameter("childId"));
            f.setFriendName(Validator.trim(req.getParameter("friendName")));
            f.setAddress(Validator.trim(req.getParameter("address")));
            f.setGender(req.getParameter("gender"));
            f.setPhoneNo(Validator.trim(req.getParameter("phoneNo")));

            String err = validate(f, u);
            if (err != null) {
                req.setAttribute("error", err);
                req.setAttribute("friend", f);
                req.setAttribute("children", childDAO.findByUser(u));
                req.getRequestDispatcher("/user/friend-form.jsp").forward(req, res);
                return;
            }
            if (upd) {
                if (dao.findOwned(f.getFriendId(), u) == null) { res.sendError(403, "Access denied"); return; }
                dao.update(f, u);
                res.sendRedirect(ctx + "/user/friend?action=list&msg=Friend+details+updated.");
            } else {
                f.setFriendId(IdGenerator.next("FR"));
                dao.insert(f);
                res.sendRedirect(ctx + "/user/friend?action=list&msg=Friend+added+successfully.");
            }
        } catch (Exception e) {
            log("Friend write failed", e);
            res.sendRedirect(ctx + "/user/friend?action=list&err=Could+not+save+friend+record.");
        }
    }

    private String validate(Friend f, String u) throws Exception {
        if (Validator.blank(f.getChildId())) return "Please select a child.";
        if (childDAO.findByIdAndUser(f.getChildId(), u) == null) return "Invalid child selected.";
        if (Validator.blank(f.getFriendName())) return "Friend name is required.";
        if (!Validator.len(f.getFriendName(), 50)) return "Friend name must be within 50 characters.";
        if (Validator.blank(f.getAddress())) return "Friend address is required.";
        if (!Validator.len(f.getAddress(), 255)) return "Address must be within 255 characters.";
        if (Validator.blank(f.getGender())) return "Please select gender.";
        if (!Validator.mobile(f.getPhoneNo())) return "Enter a valid 10-digit parent contact number.";
        return null;
    }
}