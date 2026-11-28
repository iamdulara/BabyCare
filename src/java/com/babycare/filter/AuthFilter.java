
package com.babycare.filter;

import com.babycare.model.User;
import com.babycare.util.CsrfUtil;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Filter initialization
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        res.setHeader("Pragma", "no-cache");
        res.setDateHeader("Expires", 0);

        HttpSession session = req.getSession(false);

        Object loginObject = (session == null)
                ? null
                : session.getAttribute("loginUser");

        if (!(loginObject instanceof User)) {
            res.sendRedirect(req.getContextPath() + "/root/login.jsp");
            return;
        }

        User user = (User) loginObject;

        String path = req.getServletPath();

        if (path.startsWith("/user/")) {

            if (!"Parent".equalsIgnoreCase(user.getUsertype())) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN, "Parent access only");
                return;
            }

        } else if ("/change-password".equals(path)) {

            if (!user.isAdmin() && !"Parent".equalsIgnoreCase(user.getUsertype())) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        }

        req.setAttribute("csrfToken", CsrfUtil.getToken(session));

        chain.doFilter(req, res);
    }

    @Override
    public void destroy() {
        // Filter cleanup
    }
}
