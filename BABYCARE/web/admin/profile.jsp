<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Personal Information"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<style>
.profile-ui-card{padding:26px 30px;border:1px solid var(--border-color,#dce7f5);border-radius:18px;background:var(--card-bg,#fff);box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.profile-ui-heading{display:flex;align-items:center;gap:14px;margin-bottom:8px}
.profile-ui-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}
.profile-ui-heading h2{margin:0;font-size:25px}
.profile-ui-sub{color:#647b98;margin:8px 0 20px}
.profile-ui-form{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px 20px}
.profile-ui-form .field{min-width:0}
.profile-ui-form label{display:block;margin-bottom:7px;color:#637791;font-size:12px;font-weight:700;letter-spacing:.04em;text-transform:uppercase}
.profile-ui-form input,.profile-ui-form select{box-sizing:border-box;width:100%;min-width:0;padding:12px 14px;border:1px solid #d9e5f3;border-radius:10px;background:#fff;color:#24466c;font:inherit}
.profile-ui-form input[readonly]{background:#f6f9fc;color:#71839a}
.profile-ui-submit{grid-column:1/-1}
.profile-ui-submit button{border:0;border-radius:9px;padding:12px 20px;background:linear-gradient(110deg,#087ac5,#20a9d4);color:#fff;font-weight:700;cursor:pointer;box-shadow:0 4px 12px rgba(8,122,197,.18)}
@media(max-width:700px){.profile-ui-card{padding:18px}.profile-ui-form{grid-template-columns:1fr}}
</style>
<section class="card profile-ui-card">
  <div class="profile-ui-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="3.5"/><path d="M5 20a7 7 0 0 1 14 0"/></svg><h2>Personal Information</h2></div>
  <p class="profile-ui-sub">View and update your personal information.</p>
  <form class="profile-ui-form" method="post" action="${pageContext.request.contextPath}/admin/profile">
    <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
    <div class="field"><label>First Name</label><input name="firstName" required value="${profile.firstName}"></div>
    <div class="field"><label>Last Name</label><input name="lastName" required value="${profile.lastName}"></div>
    <div class="field"><label>Gender</label><select name="gender"><option>Male</option><option>Female</option><option>Other</option></select></div>
    <div class="field"><label>Mobile</label><input name="mobile" required value="${profile.mobile}"></div>
    <div class="field"><label>Date of Birth</label><input type="date" name="dob" required value="${profile.dob}"></div>
    <div class="field"><label>Email</label><input readonly value="${profile.email}"></div>
    <div class="profile-ui-submit"><button class="btn" type="submit">Update Profile</button></div>
  </form>
</section>
<jsp:include page="/includes/footer.jsp"/>