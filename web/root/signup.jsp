<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Sign Up"/></jsp:include>

<div class="card">
    <h2>Create Parent Account</h2>
    <form action="${pageContext.request.contextPath}/register" method="post" id="signupForm"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
        <div class="grid-2">
            <div><label>First Name</label>
                 <input type="text" name="firstName" maxlength="50" required></div>
            <div><label>Last Name</label>
                 <input type="text" name="lastName" maxlength="50" required></div>
            <div><label>Email</label>
                 <input type="email" name="email" maxlength="100" required></div>
            <div><label>Mobile</label>
                 <input type="text" name="mobile" maxlength="10" pattern="[6-9][0-9]{9}"
                        title="10-digit Indian mobile number" required></div>
            <div><label>Password</label>
                 <input type="password" name="password" minlength="8" required></div>
            <div><label>Confirm Password</label>
                 <input type="password" name="confirmPassword" required></div>
            <div><label>Date of Birth</label>
                 <input type="date" name="dob" required></div>
            <div><label>Gender</label>
                 <select name="gender" required>
                     <option value="">-- Select --</option>
                     <option value="Male">Male</option>
                     <option value="Female">Female</option>
                     <option value="Other">Other</option>
                 </select></div>
        </div>
        <p class="hint">Password must have 8+ characters with one uppercase, one lowercase and one digit.</p>
        <button type="submit" class="btn">Sign Up</button>
        <button type="reset" class="btn btn-secondary">Reset</button>
    </form>
    <p class="links">Already registered? <a href="login.jsp">Sign In</a></p>
</div>

<jsp:include page="/includes/footer.jsp"/>