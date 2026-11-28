<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Reports"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<section class="card report-index-card">
    <div class="report-index-heading">
        <svg class="report-heading-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V4h16v16zM8 16v-4M12 16V8M16 16V6"/></svg>
        <h2>Reports</h2>
    </div>
    <p class="report-index-kicker">Baby Care Management System</p>
    <p class="report-index-description">Choose a report to view the records stored in your Baby Care account.</p>
    <div class="report-index-grid report-index-grid-user">
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/child?action=list"><span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3.2"/><circle cx="17" cy="9" r="2.6"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg></span><span class="report-index-copy"><strong>Child Information</strong><small>View your child profiles and details</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/illness?action=list"><span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="M12 21s-8-5-8-11a4.5 4.5 0 0 1 8-3 4.5 4.5 0 0 1 8 3c0 6-8 11-8 11zM12 8v6M9 11h6"/></svg></span><span class="report-index-copy"><strong>Illness Records</strong><small>Review recorded illness information</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/product"><span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="m12 3 9 5-9 5-9-5 9-5zM3 12l9 5 9-5M3 16l9 5 9-5"/></svg></span><span class="report-index-copy"><strong>Food &amp; Products</strong><small>View food and product catalogue</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/friend?action=list"><span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3"/><circle cx="17" cy="9" r="2.5"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg></span><span class="report-index-copy"><strong>Friend Details</strong><small>View saved friend information</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/event?action=list"><span class="report-index-icon"><svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 3v4M17 3v4M3 10h18M8 14h3M8 17h3"/></svg></span><span class="report-index-copy"><strong>Event Details</strong><small>View saved events and activities</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/query"><span class="report-index-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg></span><span class="report-index-copy"><strong>Queries &amp; Responses</strong><small>Review messages and responses</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/search"><span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/></svg></span><span class="report-index-copy"><strong>Master Search</strong><small>Search your available records</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
        <a class="report-index-tile" href="${pageContext.request.contextPath}/user/profile"><span class="report-index-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></svg></span><span class="report-index-copy"><strong>Personal Details</strong><small>View your account information</small></span><svg class="report-index-arrow" viewBox="0 0 24 24"><path d="m9 5 7 7-7 7"/></svg></a>
    </div>
    <button class="btn report-index-print no-print" type="button" onclick="window.print()"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 9V3h12v6M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2M6 14h12v7H6z"/></svg>Print this report index</button>
</section>
<jsp:include page="/includes/footer.jsp"/>
