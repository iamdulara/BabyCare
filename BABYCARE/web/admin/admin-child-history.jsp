<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Child History | Baby Care</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f5f7fb;color:#243047;font-family:Arial,sans-serif}
.wrap{max-width:1150px;margin:30px auto;padding:0 18px}
.top{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap}
h1{margin:0;font-size:26px}.sub{color:#6b7280;margin:8px 0 22px}
.btn{display:inline-block;padding:10px 14px;border-radius:8px;text-decoration:none;background:#2563eb;color:white;font-weight:600}
.panel{background:white;border:1px solid #e5e7eb;border-radius:12px;padding:18px;overflow:auto}
table{border-collapse:collapse;width:100%;min-width:850px}th,td{text-align:left;padding:12px;border-bottom:1px solid #e5e7eb;vertical-align:top}
th{background:#f8fafc;color:#475569;font-size:13px}td{font-size:14px;white-space:pre-wrap;overflow-wrap:anywhere}
.tag{display:inline-block;background:#eaf2ff;color:#1d4ed8;border-radius:20px;padding:4px 9px;font-size:12px;font-weight:bold}
.empty{text-align:center;color:#64748b;padding:30px}
</style>
</head>
<body>
<div class="wrap">
<div class="top">
  <div><h1>Child Change History</h1><p class="sub">Audit trail of changes and deactivation records.</p></div>
  <a class="btn" href="<%=ctx%>/admin/child?action=view&id=<c:out value='${child.childId}'/>">Back to Child Details</a>
</div>
<div class="panel">
<c:choose>
<c:when test="${not empty history}">
<table>
<thead><tr><th>Date &amp; Time</th><th>Action</th><th>Field</th><th>Previous Value</th><th>New Value</th><th>Actor</th><th>Role</th><th>Reason</th></tr></thead>
<tbody>
<c:forEach var="h" items="${history}">
<tr>
<td><c:out value="${h.created_at}"/></td>
<td><span class="tag"><c:out value="${h.action_type}"/></span></td>
<td><c:out value="${h.field_name}" default="—"/></td>
<td><c:out value="${h.old_value}" default="—"/></td>
<td><c:out value="${h.new_value}" default="—"/></td>
<td><c:out value="${h.actor_id}"/></td>
<td><c:out value="${h.actor_role}"/></td>
<td><c:out value="${h.reason}"/></td>
</tr>
</c:forEach>
</tbody></table>
</c:when>
<c:otherwise><div class="empty">No history records are available for this child.</div></c:otherwise>
</c:choose>
</div>
</div>
</body>
</html>
