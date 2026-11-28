<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Login"/></jsp:include>

<div class="card card-narrow">
    <h2>Sign In</h2>
    <form action="${pageContext.request.contextPath}/login" method="post"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
        <label>Email Address</label>
        <input type="email" name="email" maxlength="100" required
               value="<c:out value='${param.email}'/>" placeholder="you@example.com">
        <label>Password</label>
        <input type="password" name="password" required placeholder="Enter password">
        <button type="submit" class="btn">Login</button>
    </form>
    <p class="links">
        <a href="forgot-password.jsp">Forgot password?</a> &nbsp;|&nbsp;
        <a href="signup.jsp">Create a new account</a>
    </p>
</div>

<jsp:include page="/includes/footer.jsp"/>