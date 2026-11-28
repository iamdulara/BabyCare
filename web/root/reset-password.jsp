<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${sessionScope.otpVerified ne true}">
    <c:redirect url="/root/forgot-password.jsp"/>
</c:if>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Reset Password"/></jsp:include>

<div class="card card-narrow">
    <h2>Set New Password</h2>
    <form action="${pageContext.request.contextPath}/forgot-password" method="post" id="resetForm"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
        <input type="hidden" name="action" value="reset">
        <label>New Password</label>
        <input type="password" name="password" minlength="8" required>
        <label>Confirm Password</label>
        <input type="password" name="confirmPassword" required>
        <button type="submit" class="btn">Reset Password</button>
    </form>
</div>

<jsp:include page="/includes/footer.jsp"/>