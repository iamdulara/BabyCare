<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Child Information"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<style>
.child-management-card{padding:26px 30px;border:1px solid var(--border-color,#dce7f5);border-radius:18px;background:var(--card-bg,#fff);box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.child-management-heading{display:flex;align-items:center;gap:14px;margin-bottom:6px}.child-management-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}.child-management-heading h2{margin:0;font-size:25px}
.child-management-sub{color:#647b98;margin:8px 0 20px}.child-management-search{display:flex;gap:10px;margin:0 0 18px}.child-management-search input{flex:1;min-width:0;padding:12px 14px;border:1px solid #d9e5f3;border-radius:10px;font:inherit}.child-management-search button,.child-management-search a,.child-actions .btn,.child-actions button{border:0;border-radius:9px;padding:10px 14px;font-weight:700;text-decoration:none;cursor:pointer}
.child-management-search button{background:#087ac5;color:white}.child-clear,.child-view{background:#e8f2ff;color:#1762b3}.child-edit{background:#fff3d9;color:#9b6400}.child-delete{background:#ffe8e9;color:#bd3035}
.child-table-wrap{overflow:auto;border:1px solid #e1eaf4;border-radius:12px}.child-management-card table{width:100%;border-collapse:collapse;min-width:780px}.child-management-card th,.child-management-card td{padding:15px 13px;text-align:left;border-bottom:1px solid #e8eef5}.child-management-card th{background:#f4f8fc;color:#637791;font-size:12px;letter-spacing:.04em;text-transform:uppercase}.child-management-card tbody tr:hover{background:#f8fbff}.child-actions{display:flex;gap:7px;align-items:center}.child-actions form{margin:0}.child-empty{text-align:center;padding:35px;color:#71839a}.child-alert{padding:12px 15px;border-radius:10px;margin:12px 0}.child-alert.ok{background:#e8f8ef;color:#187343}.child-alert.err{background:#fff0f0;color:#b42318}
@media(max-width:650px){.child-management-card{padding:17px}.child-management-search{flex-direction:column}.child-management-search button,.child-management-search a{display:block;text-align:center}}
@media print{.child-management-search,.child-actions,.no-print,.sidenav{display:none!important}.child-management-card{box-shadow:none;border:0;margin:0;padding:0}}
</style>
<script>
function confirmChildDelete(form){var reason=prompt("Enter the reason for deleting/deactivating this child record:");if(reason===null)return false;reason=reason.trim();if(!reason){alert("Deletion reason is mandatory.");return false;}if(reason.length>500){alert("Reason cannot exceed 500 characters.");return false;}if(!confirm("Are you sure you want to deactivate this child record?\n\nThe linked records will be preserved."))return false;form.querySelector("[name='reason']").value=reason;return true;}
</script>
<section class="card child-management-card">
  <div class="child-management-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="3.2"/><circle cx="17" cy="9" r="2.6"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg><h2>Child Information</h2></div>
  <p class="child-management-sub">View and manage all registered children.</p>
  <c:if test="${not empty param.msg}"><div class="child-alert ok"><c:out value="${param.msg}"/></div></c:if>
  <c:if test="${not empty param.err}"><div class="child-alert err"><c:out value="${param.err}"/></div></c:if>
  <form class="child-management-search" method="get" action="${pageContext.request.contextPath}/admin/child">
    <input type="text" name="q" placeholder="Search child name or ID..." value="<c:out value='${q}'/>" aria-label="Search child name or ID">
    <button type="submit">Search</button><a class="child-clear" href="${pageContext.request.contextPath}/admin/child">Clear</a>
  </form>
  <div class="child-table-wrap"><table><thead><tr><th>Child ID</th><th>Child Name</th><th>Gender</th><th>Date of Birth</th><th>Parent ID</th><th>Actions</th></tr></thead><tbody>
  <c:forEach var="child" items="${children}"><tr>
    <td><c:out value="${child.childId}"/></td><td><strong><c:out value="${child.firstName}"/></strong></td><td><c:out value="${child.gender}"/></td><td><c:out value="${child.dob}"/></td><td><c:out value="${child.userId}"/></td>
    <td><div class="child-actions"><a class="child-actions btn child-view" href="${pageContext.request.contextPath}/admin/child?action=view&amp;id=${fn:escapeXml(child.childId)}">View</a><a class="btn child-edit" href="${pageContext.request.contextPath}/admin/child?action=edit&amp;id=${fn:escapeXml(child.childId)}">Edit</a>
      <form method="post" action="${pageContext.request.contextPath}/admin/child" onsubmit="return confirmChildDelete(this);"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<c:out value='${child.childId}'/>"><input type="hidden" name="reason" value=""><button type="submit" class="child-delete">Delete</button></form>
    </div></td></tr></c:forEach>
  <c:if test="${empty children}"><tr><td colspan="6" class="child-empty">No child records found.</td></tr></c:if>
  </tbody></table></div>
</section>
<jsp:include page="/includes/footer.jsp"/>
