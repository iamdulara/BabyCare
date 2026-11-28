<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Illness Records"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<section class="card">
<div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap"><div><h2>Illness Records</h2><p class="hint">Baby Care Management System</p></div></div>

<p><a class="btn" href="${pageContext.request.contextPath}/user/illness?action=new">+ Add Illness Record</a></p><table class="data"><tr><th>Child</th><th>Illness</th><th>Doctor</th><th>Hospital</th><th>Illness Date</th><th>Actions</th></tr><c:forEach items="${illnessList}" var="i"><tr><td>${i.childName}</td><td>${i.illnessName}</td><td>${i.doctorName}</td><td>${i.hospitalName}</td><td>${i.illnessDate}</td><td><a href="${pageContext.request.contextPath}/user/illness?action=edit&id=${i.appointmentId}">Edit</a><form method="post" action="${pageContext.request.contextPath}/user/illness" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${i.appointmentId}"><button class="btn btn-danger btn-sm">Delete</button></form></td></tr></c:forEach></table>
</section>
<jsp:include page="/includes/footer.jsp"/>