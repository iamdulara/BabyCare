<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Add / Update Friend"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<section class="card">
<div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap"><div><h2>Add / Update Friend</h2><p class="hint">Baby Care Management System</p></div></div>
<form method="post" action="${pageContext.request.contextPath}/user/friend"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="${empty friend.friendId ? 'insert' : 'update'}"><input type="hidden" name="friendId" value="${friend.friendId}"><label>Child</label><select name="childId" required><c:forEach items="${children}" var="c"><option value="${c.childId}">${c.firstName}</option></c:forEach></select><label>Friend Name</label><input name="friendName" required value="${friend.friendName}"><label>Address</label><input name="address" required value="${friend.address}"><label>Gender</label><select name="gender"><option>Male</option><option>Female</option><option>Other</option></select><label>Parent Phone</label><input name="phoneNo" required value="${friend.phoneNo}"><button class="btn">Save Friend</button></form>
</section>
<jsp:include page="/includes/footer.jsp"/>