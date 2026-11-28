
package com.babycare.util;

import com.babycare.model.User;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import javax.servlet.ServletContext;
import javax.servlet.http.*;
import javax.servlet.http.HttpSessionContext;
import java.util.Enumeration;

public class TabSessionUtil {

    public static final String TAB_PARAM = "tabId";
    private static final String TAB_USERS = "BC_TAB_USERS";

    private TabSessionUtil() {
    }

    @SuppressWarnings("unchecked")
    private static Map<String, User> getTabUsers(HttpSession session) {
        synchronized (session) {
            Object obj = session.getAttribute(TAB_USERS);

            if (obj instanceof Map) {
                return (Map<String, User>) obj;
            }

            Map<String, User> map = new ConcurrentHashMap<>();
            session.setAttribute(TAB_USERS, map);
            return map;
        }
    }

    public static String createTabSession(
            HttpServletRequest req, User user) {

        HttpSession session = req.getSession(true);
        session.setMaxInactiveInterval(30 * 60);

        String tabId = UUID.randomUUID().toString();
        getTabUsers(session).put(tabId, user);

        return tabId;
    }

    /*
     * Read tabId directly from query string.
     * This is important for multipart file upload requests.
     */
    private static String extractTabIdFromQuery(String query) {

        if (query == null || query.isEmpty()) {
            return null;
        }

        try {
            String[] pairs = query.split("&");

            for (String pair : pairs) {
                String[] parts = pair.split("=", 2);

                String key = URLDecoder.decode(
                        parts[0], StandardCharsets.UTF_8.name());

                if (TAB_PARAM.equals(key)) {

                    String value = parts.length > 1
                            ? URLDecoder.decode(
                                    parts[1],
                                    StandardCharsets.UTF_8.name())
                            : "";

                    if (!value.trim().isEmpty()) {
                        return value;
                    }
                }
            }

        } catch (Exception e) {
            return null;
        }

        return null;
    }

    /*
     * Resolve tabId using:
     * 1. URL query string
     * 2. Request parameter
     * 3. Same-page Referer query string
     */
    public static String resolveTabId(HttpServletRequest req) {

        String tabId = extractTabIdFromQuery(
                req.getQueryString());

        if (tabId != null) {
            return tabId;
        }

        try {
            tabId = req.getParameter(TAB_PARAM);

            if (tabId != null && !tabId.trim().isEmpty()) {
                return tabId;
            }
        } catch (Exception ignored) {
            // Multipart parsing may not yet be available.
        }

        String referer = req.getHeader("Referer");

        if (referer != null) {
            try {
                java.net.URI uri = new java.net.URI(referer);

                String refererTabId = extractTabIdFromQuery(
                        uri.getRawQuery());

                if (refererTabId != null) {
                    return refererTabId;
                }

            } catch (Exception ignored) {
                // Invalid referer; do not resolve from it.
            }
        }

        return null;
    }

    public static User getLoggedInUser(HttpServletRequest req) {

        HttpSession session = req.getSession(false);

        if (session == null) {
            return null;
        }

        String tabId = resolveTabId(req);

        if (tabId == null) {
            return null;
        }

        return getTabUsers(session).get(tabId);
    }

    public static void logoutTab(HttpServletRequest req) {

        HttpSession session = req.getSession(false);

        if (session == null) {
            return;
        }

        String tabId = resolveTabId(req);

        if (tabId != null) {
            getTabUsers(session).remove(tabId);
        }

        if (getTabUsers(session).isEmpty()) {
            session.invalidate();
        }
    }

    public static HttpServletRequest wrapRequest(
            HttpServletRequest req) {
        return new TabRequestWrapper(req);
    }

    public static HttpServletResponse wrapResponse(
            HttpServletRequest req, HttpServletResponse res) {
        return new TabResponseWrapper(req, res);
    }

    private static class TabRequestWrapper
            extends HttpServletRequestWrapper {

        private final String tabId;

        TabRequestWrapper(HttpServletRequest request) {
            super(request);
            this.tabId = resolveTabId(request);
        }

        @Override
        public HttpSession getSession(boolean create) {

            HttpSession session = super.getSession(create);

            if (session == null) {
                return null;
            }

            return new TabSessionWrapper(session, tabId);
        }

        @Override
        public HttpSession getSession() {
            return getSession(true);
        }
    }

    private static class TabSessionWrapper implements HttpSession {

        private final HttpSession session;
        private final String tabId;

        TabSessionWrapper(HttpSession session, String tabId) {
            this.session = session;
            this.tabId = tabId;
        }

        @Override
        public Object getAttribute(String name) {

            if ("loginUser".equals(name)) {

                if (tabId == null) {
                    return null;
                }

                return getTabUsers(session).get(tabId);
            }

            return session.getAttribute(name);
        }

        @Override
        public void setAttribute(String name, Object value) {

            if ("loginUser".equals(name)) {

                if (tabId != null && value instanceof User) {
                    getTabUsers(session).put(tabId, (User) value);
                }

                return;
            }

            session.setAttribute(name, value);
        }

        @Override
        public void removeAttribute(String name) {

            if ("loginUser".equals(name)) {

                if (tabId != null) {
                    getTabUsers(session).remove(tabId);
                }

                return;
            }

            session.removeAttribute(name);
        }

        @Override
        public String getId() {
            return session.getId();
        }

        @Override
        public long getCreationTime() {
            return session.getCreationTime();
        }

        @Override
        public long getLastAccessedTime() {
            return session.getLastAccessedTime();
        }

        @Override
        public ServletContext getServletContext() {
            return session.getServletContext();
        }

        @Override
        public void setMaxInactiveInterval(int interval) {
            session.setMaxInactiveInterval(interval);
        }

        @Override
        public int getMaxInactiveInterval() {
            return session.getMaxInactiveInterval();
        }

        @Override
        public HttpSessionContext getSessionContext() {
            return session.getSessionContext();
        }

        @Override
        public Object getValue(String name) {
            return getAttribute(name);
        }

        @Override
        public void putValue(String name, Object value) {
            setAttribute(name, value);
        }

        @Override
        public void removeValue(String name) {
            removeAttribute(name);
        }

        @Override
        public String[] getValueNames() {
            return session.getValueNames();
        }

        @Override
        public Enumeration<String> getAttributeNames() {
            return session.getAttributeNames();
        }

        @Override
        public void invalidate() {
            session.invalidate();
        }

        @Override
        public boolean isNew() {
            return session.isNew();
        }
    }

    private static class TabResponseWrapper
            extends HttpServletResponseWrapper {

        private final HttpServletRequest request;

        TabResponseWrapper(
                HttpServletRequest request,
                HttpServletResponse response) {
            super(response);
            this.request = request;
        }

        @Override
        public void sendRedirect(String location)
                throws IOException {

            String tabId = resolveTabId(request);

            if (tabId != null
                    && location != null
                    && !location.startsWith("http://")
                    && !location.startsWith("https://")
                    && !location.contains("login.jsp")
                    && !location.contains(TAB_PARAM + "=")) {

                String separator =
                        location.contains("?") ? "&" : "?";

                location = location + separator
                        + TAB_PARAM + "=" + tabId;
            }

            super.sendRedirect(location);
        }
    }
}
