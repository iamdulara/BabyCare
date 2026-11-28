<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Child Events"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<section class="card">
<div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap"><div><h2>Child Events</h2><p class="hint">Baby Care Management System</p></div></div>

<p><a class="btn" href="${pageContext.request.contextPath}/user/event?action=new">+ Add Event</a></p><table class="data"><tr><th>Child</th><th>Event</th><th>Type</th><th>Place</th><th>Guests</th><th>Organizer</th><th>Action</th></tr><c:forEach items="${events}" var="e"><tr><td>${e.childName}</td><td>${e.eventName}</td><td>${e.eventType}</td><td>${e.eventPlace}</td><td>${e.noOfGuest}</td><td>${e.eventOrganizer}</td><td><a href="${pageContext.request.contextPath}/user/event?action=edit&id=${e.eventId}">Edit</a><form method="post" action="${pageContext.request.contextPath}/user/event" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${e.eventId}"><button class="btn btn-danger btn-sm">Delete</button></form></td></tr></c:forEach></table>
</section>
<jsp:include page="/includes/footer.jsp"/>