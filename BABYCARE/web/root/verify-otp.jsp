<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Verify OTP"/></jsp:include>

<div class="card card-narrow">
    <h2>Verify OTP</h2>
    <p class="hint">OTP sent to <b>${sessionScope.otpEmail}</b>. Valid for 5 minutes.</p>
    <form action="${pageContext.request.contextPath}/forgot-password" method="post"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
        <input type="hidden" name="action" value="verify">
        <label>Enter 6-digit OTP</label>
        <input type="text" name="otp" maxlength="6" pattern="[0-9]{6}" required>
        <button type="submit" class="btn">Verify</button>
    </form>
    <p class="links"><a href="forgot-password.jsp">Resend OTP</a></p>
</div>

<jsp:include page="/includes/footer.jsp"/>