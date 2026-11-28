<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Child Friends"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<section class="card">
<div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap"><div><h2>Child Friends</h2><p class="hint">Baby Care Management System</p></div></div>

<p><a class="btn" href="${pageContext.request.contextPath}/user/friend?action=new">+ Add Friend</a> <a class="btn btn-secondary" href="${pageContext.request.contextPath}/user/event">Manage Events</a></p><table class="data"><tr><th>Child</th><th>Friend</th><th>Gender</th><th>Address</th><th>Parent Phone</th><th>Action</th></tr><c:forEach items="${friends}" var="f"><tr><td>${f.childName}</td><td>${f.friendName}</td><td>${f.gender}</td><td>${f.address}</td><td>${f.phoneNo}</td><td><a href="${pageContext.request.contextPath}/user/friend?action=edit&id=${f.friendId}">Edit</a><form method="post" action="${pageContext.request.contextPath}/user/friend" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${f.friendId}"><button class="btn btn-danger btn-sm">Delete</button></form></td></tr></c:forEach></table>
</section>
<jsp:include page="/includes/footer.jsp"/>