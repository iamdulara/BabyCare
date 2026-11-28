<%@ page contentType="text/html;charset=UTF-8" %>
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
<title>Child Change History | Baby Care</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f4f7fb;color:#17243b;font-family:Arial,Helvetica,sans-serif;padding:24px}
.wrap{max-width:1100px;margin:auto}.top{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap;margin-bottom:22px}
h1{margin:0;font-size:25px}.sub{color:#64748b;margin-top:8px}.btn{display:inline-block;padding:10px 15px;border-radius:9px;background:#2563eb;color:#fff;text-decoration:none;font-weight:bold}
.card{background:#fff;border:1px solid #e5eaf2;border-radius:14px;padding:20px;margin-bottom:16px;box-shadow:0 4px 14px #17243b0a}
.child{font-size:18px;font-weight:bold}.muted{color:#64748b}.tablewrap{overflow:auto}table{width:100%;border-collapse:collapse;min-width:1150px;table-layout:fixed}th,td{text-align:left;padding:12px;border-bottom:1px solid #e8edf4;vertical-align:top}th{background:#f8fafc;color:#475569;font-size:13px;white-space:nowrap}td{font-size:14px;white-space:pre-wrap;overflow-wrap:anywhere}th:nth-child(1),td:nth-child(1){width:155px}th:nth-child(2),td:nth-child(2){width:110px;white-space:nowrap}th:nth-child(3),td:nth-child(3){width:180px;white-space:nowrap}th:nth-child(4),td:nth-child(4){width:190px}th:nth-child(5),td:nth-child(5){width:190px}th:nth-child(6),td:nth-child(6){width:180px}th:nth-child(7),td:nth-child(7){width:300px}.pill{display:inline-block;border-radius:20px;background:#e8f1ff;color:#1d4ed8;padding:4px 9px;font-size:12px;font-weight:bold}.empty{text-align:center;padding:35px;color:#64748b}
@media(max-width:600px){body{padding:14px}.card{padding:14px}h1{font-size:21px}}
</style>
</head>
<body>
<div class="wrap">
<div class="top"><div><h1>Child Change History</h1><div class="sub">Recorded updates and actions for this child</div></div><a class="btn" href="<%=ctx%>/user/child?action=view&id=<c:out value='${child.childId}'/>">Back to Child Details</a></div>
<div class="card"><div class="child"><c:out value="${child.firstName}"/></div><div class="muted">Child ID: <c:out value="${child.childId}"/></div></div>
<div class="card tablewrap">
<c:choose>
<c:when test="${empty history}"><div class="empty">No history records have been recorded for this child yet.</div></c:when>
<c:otherwise>
<table><thead><tr><th>Date &amp; Time</th><th>Action</th><th>Field</th><th>Previous Value</th><th>New Value</th><th>Changed By</th><th>Reason</th></tr></thead><tbody>
<c:forEach items="${history}" var="h"><tr>
<td><c:out value="${h.createdAt}"/></td>
<td><span class="pill"><c:out value="${h.actionType}"/></span></td>
<td><c:out value="${h.fieldName}"/></td>
<td><c:out value="${h.oldValue}"/></td>
<td><c:out value="${h.newValue}"/></td>
<td><c:out value="${h.actorRole}"/> (<c:out value="${h.actorId}"/>)</td>
<td><c:out value="${h.reason}"/></td>
</tr></c:forEach>
</tbody></table>
</c:otherwise>
</c:choose>
</div>
</div>
</body>
</html>
