<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Reports"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<section class="card report-index-card">
    <div class="report-index-heading">
        <svg class="report-heading-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V4h16v16zM8 16v-4M12 16V8M16 16V6"/></svg>
        <h2>Reports</h2>
    </div>
    <p class="report-index-kicker">Baby Care Management System</p>
    <p class="report-index-description">Choose a report to view the records stored in the Baby Care database.</p>
    <div class="report-index-grid">
        <a class="report-index-tile" href="${pageContext.request.contextPath}/admin/child">
            <span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3.2"/><circle cx="17" cy="9" r="2.6"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg></span><span class="report-index-copy"><strong>Child Information Report</strong><small>View child details and related records</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg>
        </a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/admin/product">
            <span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="m12 3 9 5-9 5-9-5 9-5zM3 12l9 5 9-5M3 16l9 5 9-5"/></svg></span><span class="report-index-copy"><strong>Food &amp; Products Report</strong><small>View food and product catalogue records</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg>
        </a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/admin/query">
            <span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg></span><span class="report-index-copy"><strong>Queries &amp; Responses Report</strong><small>View parent queries and admin responses</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg>
        </a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/admin/search">
            <span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/></svg></span><span class="report-index-copy"><strong>Master Search (records)</strong><small>Search and view records from the system</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg>
        </a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/admin/users">
            <span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="M4 20V4h16v16zM8 16v-4M12 16V8M16 16V6"/></svg></span><span class="report-index-copy"><strong>Registered Users Report</strong><small>View all registered users (parents)</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg>
        </a>
    </div>
    <button class="btn report-index-print no-print" type="button" onclick="window.print()"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 9V3h12v6M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2M6 14h12v7H6z"/></svg>Print this report index</button>
</section>
<jsp:include page="/includes/footer.jsp"/>
