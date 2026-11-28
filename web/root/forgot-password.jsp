<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Forgot Password"/></jsp:include>

<div class="card card-narrow">
    <h2>Forgot Password</h2>
    <p class="hint">Enter your registered email. A 6-digit OTP will be sent to you.</p>
    <form action="${pageContext.request.contextPath}/forgot-password" method="post"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
        <input type="hidden" name="action" value="send">
        <label>Registered Email</label>
        <input type="email" name="email" maxlength="100" required>
        <button type="submit" class="btn">Send OTP</button>
    </form>
    <p class="links"><a href="login.jsp">Back to Login</a></p>
</div>

<jsp:include page="/includes/footer.jsp"/>