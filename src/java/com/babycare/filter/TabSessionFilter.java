
package com.babycare.filter;

import com.babycare.util.TabSessionUtil;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class TabSessionFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Filter initialization
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpServletRequest wrappedRequest =
                TabSessionUtil.wrapRequest(req);

        HttpServletResponse wrappedResponse =
                TabSessionUtil.wrapResponse(wrappedRequest, res);

        chain.doFilter(wrappedRequest, wrappedResponse);
    }

    @Override
    public void destroy() {
        // Filter cleanup
    }
}
