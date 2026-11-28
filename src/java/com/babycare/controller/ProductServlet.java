package com.babycare.controller;

import com.babycare.dao.ProductDAO;
import com.babycare.model.Product;
import com.babycare.model.User;
import com.babycare.util.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** User = read only.  Admin = add / update / delete. */
@WebServlet({"/user/product", "/admin/product"})
public class ProductServlet extends HttpServlet {

    private final ProductDAO dao = new ProductDAO();

    private boolean admin(HttpServletRequest r) {
        return ((User) r.getSession().getAttribute("loginUser")).isAdmin();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        boolean adm = admin(req);
        String action = req.getParameter("action");
        if (action == null) action = "list";
        try {
            if (adm && "new".equals(action)) {
                req.setAttribute("product", new Product());
                req.getRequestDispatcher("/admin/product-form.jsp").forward(req, res);
                return;
            }
            if (adm && "edit".equals(action)) {
                Product p = dao.findById(req.getParameter("id"));
                if (p == null) { res.sendError(404, "Product not found"); return; }
                req.setAttribute("product", p);
                req.getRequestDispatcher("/admin/product-form.jsp").forward(req, res);
                return;
            }
            String key = req.getParameter("q");
            req.setAttribute("products", Validator.blank(key) ? dao.findAll() : dao.search(key.trim()));
            req.setAttribute("q", key);
            req.getRequestDispatcher(adm ? "/admin/product-list.jsp" : "/user/products.jsp")
               .forward(req, res);
        } catch (Exception e) {
            log("Product read failed", e);
            throw new ServletException("Could not load food & product information.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!admin(req)) { res.sendError(403, "Only administrator can manage products."); return; }
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String ctx = req.getContextPath();
        try {
            if ("delete".equals(action)) {
                int n = dao.delete(req.getParameter("id"));
                res.sendRedirect(ctx + "/admin/product?msg="
                        + (n > 0 ? "Product+deleted." : "Product+not+found."));
                return;
            }
            boolean upd = "update".equals(action);
            Product p = new Product();
            p.setProductId(req.getParameter("productId"));
            p.setName(Validator.trim(req.getParameter("name")));
            p.setType(req.getParameter("type"));
            p.setBrand(Validator.trim(req.getParameter("brand")));
            p.setDetails(Validator.trim(req.getParameter("details")));

            Integer qty = Validator.nonNegativeInt(Validator.nz(req.getParameter("quantity")));
            String err = (qty == null)
                    ? "Quantity must be a whole number (0 or more)." : validate(p);
            if (err == null) p.setQuantity(qty);

            if (err != null) {
                req.setAttribute("error", err);
                req.setAttribute("product", p);
                req.getRequestDispatcher("/admin/product-form.jsp").forward(req, res);
                return;
            }
            if (upd) {
                if (dao.findById(p.getProductId()) == null) { res.sendError(404, "Product not found"); return; }
                dao.update(p);
                res.sendRedirect(ctx + "/admin/product?msg=Product+updated.");
            } else {
                p.setProductId(IdGenerator.next("PR"));
                dao.insert(p);
                res.sendRedirect(ctx + "/admin/product?msg=Product+added+successfully.");
            }
        } catch (Exception e) {
            log("Product write failed", e);
            res.sendRedirect(ctx + "/admin/product?err=Could+not+save+product.");
        }
    }

    private String validate(Product p) {
        if (Validator.blank(p.getName())) return "Product name is required.";
        if (!Validator.len(p.getName(), 100)) return "Name must be within 100 characters.";
        if (Validator.blank(p.getType())) return "Please select product category.";
        if (Validator.blank(p.getBrand())) return "Brand is required.";
        if (!Validator.len(p.getBrand(), 50)) return "Brand must be within 50 characters.";
        if (Validator.blank(p.getDetails())) return "Product details are required.";
        if (!Validator.len(p.getDetails(), 255)) return "Details must be within 255 characters.";
        return null;
    }
}