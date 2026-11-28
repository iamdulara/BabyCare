<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Contact Us"/></jsp:include>

<div class="website-contact-grid">
    <div class="website-page-card">
        <h2 class="website-title-with-icon"><svg class="page-title-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg><span>Administrator Contact</span></h2>
        <table class="data">
            <tr><th>Contact Person</th><td>System Administrator</td></tr>
            <tr><th>Email</th><td>${adminEmail}</td></tr>
            <tr><th>Phone</th><td>+91-90000-00000</td></tr>
            <tr><th>Address</th><td>Study Centre 07162 (P), IGNOU, New Delhi &ndash; 110068</td></tr>
            <tr><th>Support Hours</th><td>Mon &ndash; Sat, 10:00 AM to 6:00 PM</td></tr>
        </table>
        <p class="hint">Registered users can also raise a tracked query from
           <b>Dashboard &rarr; Query &amp; Response</b>.</p>
    </div>

    <div class="website-page-card">
        <h2 class="website-title-with-icon"><svg class="page-title-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg><span>Send Us A Message</span></h2>
        <form action="${pageContext.request.contextPath}/contact" method="post"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
            <label>Your Email</label>
            <input type="email" name="email" maxlength="100" required>
            <label>Mobile</label>
            <input type="text" name="phone" maxlength="10" pattern="[6-9][0-9]{9}" required>
            <label>Subject</label>
            <input type="text" name="subject" maxlength="100" required>
            <label>Message</label>
            <textarea name="message" rows="6" maxlength="1000" required></textarea>
            <button type="submit" class="btn">Submit</button>
            <button type="reset" class="btn btn-secondary">Clear</button>
        </form>
    </div>
</div>

<jsp:include page="/includes/footer.jsp"/>