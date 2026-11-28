<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Change Password"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<style>
.password-management-card{padding:26px 30px;border:1px solid #D9E8F5;border-radius:18px;background:#fff;box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px;color:#17365D}
.password-management-heading{display:flex;align-items:center;gap:14px;margin-bottom:6px}
.password-management-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;flex:none}
.password-management-heading h2{margin:0;padding-bottom:12px;font-size:25px;color:#12365F;border-bottom:1px solid #D6E6F4;min-width:240px}
.password-management-sub{color:#647b98;margin:8px 0 20px}
.password-management-form{max-width:920px;display:grid;grid-template-columns:1fr;gap:5px}
.password-management-form label{display:block;margin:8px 0 6px;color:#58799D;font-size:.74rem;font-weight:800;text-transform:uppercase;letter-spacing:.8px}
.password-management-form input[type=password]{width:100%;padding:12px 14px;border:1px solid #C9DDF0;border-radius:10px;background:#fff;color:#17365D;font:inherit;box-sizing:border-box}
.password-management-form input[type=password]:focus{outline:none;border-color:#2585C4;box-shadow:0 0 0 3px rgba(37,133,196,.12)}
.password-management-form button{justify-self:start;border:0;border-radius:10px;padding:12px 22px;margin-top:12px;background:linear-gradient(105deg,#087CC2 0%,#20A9DB 100%);color:#fff;font-weight:800;cursor:pointer;box-shadow:0 5px 14px rgba(37,125,181,.18)}
.password-management-alert{padding:12px 15px;border-radius:10px;margin:0 0 16px}
.password-management-alert.error{background:#FFF1F2;color:#B42335;border:1px solid #F4C6CD}
.password-management-alert.success{background:#E9F9F1;color:#16734B;border:1px solid #C8EBDD}
@media(max-width:760px){.password-management-card{padding:18px}.password-management-heading h2{font-size:22px}}
</style>
<section class="password-management-card">
  <div class="password-management-heading">
    <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v3"/></svg>
    <h2>Change Password</h2>
  </div>
  <p class="password-management-sub">Update your account password securely.</p>
  <c:if test="${not empty error}"><div class="password-management-alert error"><c:out value="${error}"/></div></c:if>
  <c:if test="${not empty success}"><div class="password-management-alert success"><c:out value="${success}"/></div></c:if>
  <form class="password-management-form" method="post" action="${pageContext.request.contextPath}/change-password">
    <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
    <label>Current Password</label>
    <input type="password" name="oldPassword" required autocomplete="current-password">
    <label>New Password</label>
    <input type="password" name="newPassword" required minlength="8" autocomplete="new-password">
    <label>Confirm New Password</label>
    <input type="password" name="confirmPassword" required minlength="8" autocomplete="new-password">
    <button type="submit">Change Password</button>
  </form>
</section>
<jsp:include page="/includes/footer.jsp"/>
