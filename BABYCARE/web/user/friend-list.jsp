<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Child Friends"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>

<style>
.bc-list-card{padding:26px 30px;border:1px solid var(--border-color,#dce7f5);border-radius:18px;background:var(--card-bg,#fff);box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.bc-list-heading{display:flex;align-items:center;gap:14px;margin-bottom:6px}.bc-list-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}.bc-list-heading h2{margin:0;font-size:25px;color:#173d67}
.bc-list-sub{color:#647b98;margin:8px 0 20px}.bc-list-add{display:inline-flex;background:#087ac5;color:#fff;padding:10px 14px;border-radius:9px;text-decoration:none;font-weight:700;margin:0 0 18px}
.bc-list-actions{display:flex;gap:8px;align-items:center;flex-wrap:wrap}.bc-list-table-wrap{overflow:auto;border:1px solid #e1eaf4;border-radius:12px}
.bc-list-card table{width:100%;border-collapse:collapse;min-width:780px}.bc-list-card th,.bc-list-card td{padding:15px 13px;text-align:left;border-bottom:1px solid #e8eef5}.bc-list-card th{background:#f4f8fc;color:#637791;font-size:12px;letter-spacing:.04em;text-transform:uppercase}.bc-list-card tbody tr:hover{background:#f8fbff}
.bc-list-card td a:not(.btn){color:#087ac5;font-weight:700}.bc-list-card .btn{border:0;border-radius:9px;padding:9px 13px;font-weight:700;text-decoration:none;display:inline-block}.bc-list-card .btn-danger{background:#fff0f1;color:#b42336}.bc-list-card .bc-list-empty{text-align:center;padding:35px;color:#71839a}
</style>
<section class="card bc-list-card">
<div class="bc-list-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="3.2"/><circle cx="17" cy="9" r="2.6"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg><h2>Friend Details</h2></div><p class="bc-list-sub">View and manage your records.</p>

<p><a class="bc-list-add" href="${pageContext.request.contextPath}/user/friend?action=new">+ Add Friend</a> <a class="btn btn-secondary" href="${pageContext.request.contextPath}/user/event">Manage Events</a></p><div class="bc-list-table-wrap"><table class="data"><tr><th>Child</th><th>Friend</th><th>Gender</th><th>Address</th><th>Parent Phone</th><th>Action</th></tr><c:forEach items="${friends}" var="f"><tr><td>${f.childName}</td><td>${f.friendName}</td><td>${f.gender}</td><td>${f.address}</td><td>${f.phoneNo}</td><td><a href="${pageContext.request.contextPath}/user/friend?action=edit&id=${f.friendId}">Edit</a><form method="post" action="${pageContext.request.contextPath}/user/friend" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${f.friendId}"><button class="btn btn-danger btn-sm">Delete</button></form></td></tr></c:forEach></table></div>
</section>
<jsp:include page="/includes/footer.jsp"/>