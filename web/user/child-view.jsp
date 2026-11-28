<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Child Details | Baby Care</title>
<style>
*{box-sizing:border-box}body{margin:0;padding:24px;background:#f4f7fb;color:#17243b;font-family:Arial,Helvetica,sans-serif}.wrap{max-width:1000px;margin:auto}.top{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap;margin-bottom:20px}h1{margin:0;font-size:26px}.sub{color:#64748b;margin-top:7px}.btn{display:inline-block;padding:10px 15px;border-radius:9px;text-decoration:none;background:#2563eb;color:#fff;font-weight:bold}.btn.secondary{background:#475569}.card{background:#fff;border:1px solid #e5eaf2;border-radius:14px;padding:22px;margin-bottom:18px;box-shadow:0 4px 14px #17243b0a}.profile{display:flex;gap:24px;align-items:flex-start;flex-wrap:wrap}.photo{width:180px;height:180px;object-fit:cover;border-radius:14px;background:#eef2f7}.details{flex:1;min-width:240px}.grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px}.item{padding:12px;background:#f8fafc;border-radius:10px}.label{font-size:12px;color:#64748b;margin-bottom:5px}.value{font-weight:600;word-break:break-word}.section{font-size:18px;margin:0 0 16px}.empty{color:#64748b;text-align:center;padding:20px}@media(max-width:600px){body{padding:14px}.card{padding:15px}.grid{grid-template-columns:1fr}.photo{width:140px;height:140px}}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><div><h1>Child Details</h1><div class="sub">View your child's information and related records</div></div><a class="btn secondary" href="<%=ctx%>/user/child?action=list">Back to Children</a></div>
<div class="card">
<div class="profile">
<c:if test="${not empty child.photo}"><img class="photo" src="<%=ctx%>/gallery-image/${child.photo}" alt="Child photo"></c:if>
<div class="details"><h2 style="margin-top:0"><c:out value="${child.firstName}"/></h2><div class="grid">
<div class="item"><div class="label">Child ID</div><div class="value"><c:out value="${child.childId}"/></div></div>
<div class="item"><div class="label">Date of Birth</div><div class="value"><c:out value="${child.dob}"/></div></div>
<div class="item"><div class="label">Gender</div><div class="value"><c:out value="${child.gender}"/></div></div>
<div class="item"><div class="label">Phone</div><div class="value"><c:out value="${child.phone}"/></div></div>
<div class="item"><div class="label">Father's Name</div><div class="value"><c:out value="${child.fatherName}"/></div></div>
<div class="item"><div class="label">Mother's Name</div><div class="value"><c:out value="${child.motherName}"/></div></div>
<div class="item"><div class="label">Birth Place</div><div class="value"><c:out value="${child.birthPlace}"/></div></div>
<div class="item"><div class="label">Country</div><div class="value"><c:out value="${child.country}"/></div></div>
<div class="item" style="grid-column:1/-1"><div class="label">Address</div><div class="value"><c:out value="${child.address}"/></div></div>
</div></div></div></div>
<div class="card"><h3 class="section">History &amp; Actions</h3><a class="btn" href="<%=ctx%>/user/child?action=history&amp;id=<c:out value='${child.childId}'/>">View Child Change History</a><a class="btn secondary" style="margin-left:8px" href="<%=ctx%>/user/child?action=edit&amp;id=<c:out value='${child.childId}'/>">Edit Child Details</a></div>
<div class="card"><h3 class="section">Illness Records</h3><c:choose><c:when test="${empty illnessList}"><div class="empty">No illness records found.</div></c:when><c:otherwise><div class="grid"><c:forEach items="${illnessList}" var="ill"><div class="item"><div class="value"><c:out value="${ill.illnessName}"/></div><div class="label">Doctor: <c:out value="${ill.doctorName}"/></div><div class="label">Hospital: <c:out value="${ill.hospitalName}"/></div><div class="label">Date: <c:out value="${ill.illnessDate}"/></div></div></c:forEach></div></c:otherwise></c:choose></div>
</div>
</body>
</html>
