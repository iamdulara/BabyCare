<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Registered Users"/></jsp:include>
<section class="card">
  <div class="report-heading"><h2>Registered Users</h2></div>
  <p class="hint">Account records registered in the Baby Care system.</p>
  <div style="overflow-x:auto">
    <table class="table">
      <thead><tr><th>User ID</th><th>Name</th><th>Email</th><th>Mobile</th><th>Gender</th><th>Date of Birth</th><th>Role</th></tr></thead>
      <tbody>
        <c:forEach items="${users}" var="u">
          <tr><td><c:out value="${u.userId}"/></td><td><c:out value="${u.fullName}"/></td><td><c:out value="${u.email}"/></td><td><c:out value="${u.mobile}"/></td><td><c:out value="${u.gender}"/></td><td><c:out value="${u.dob}"/></td><td><c:out value="${u.usertype}"/></td></tr>
        </c:forEach>
        <c:if test="${empty users}"><tr><td colspan="7">No user records found.</td></tr></c:if>
      </tbody>
    </table>
  </div>
  <a class="back no-print" href="${pageContext.request.contextPath}/admin/reports.jsp">← Back to Reports</a>
</section>
<jsp:include page="/includes/footer.jsp"/>
