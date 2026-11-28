
package com.babycare.filter;

import com.babycare.util.CsrfUtil;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class CsrfFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Filter initialization
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String method = req.getMethod();
        String contentType = req.getContentType();

        boolean multipart = contentType != null
                && contentType.toLowerCase().startsWith("multipart/");

        HttpSession session = req.getSession(
                method.equalsIgnoreCase("GET") || !multipart
        );

        if (session != null) {
            req.setAttribute("csrfToken", CsrfUtil.getToken(session));
        }

        if ("POST".equalsIgnoreCase(method) && !multipart) {

            if (session == null
                    || !CsrfUtil.isValid(session, req.getParameter("csrfToken"))) {

                res.sendError(
                        HttpServletResponse.SC_FORBIDDEN,
                        "Invalid or missing CSRF token"
                );
                return;
            }
        }

        chain.doFilter(req, res);
    }

    @Override
    public void destroy() {
        // Filter cleanup
    }
}
