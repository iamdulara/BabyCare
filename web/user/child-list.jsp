<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Child Information"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<style>
.user-child-card{padding:26px 30px;border:1px solid var(--border-color,#dce7f5);border-radius:18px;background:var(--card-bg,#fff);box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.user-child-heading{display:flex;align-items:center;gap:14px;margin-bottom:6px}.user-child-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}.user-child-heading h2{margin:0;font-size:25px}
.user-child-sub{color:#647b98;margin:8px 0 20px}.user-child-search{display:flex;gap:10px;margin:0 0 18px}.user-child-search input{flex:1;min-width:0;padding:12px 14px;border:1px solid #d9e5f3;border-radius:10px;font:inherit}.user-child-search button,.user-child-search a,.user-child-actions .btn{border:0;border-radius:9px;padding:10px 14px;font-weight:700;text-decoration:none;cursor:pointer}
.user-child-search button{background:#087ac5;color:white}.user-child-clear{background:#e8f2ff;color:#1762b3}.user-child-add{display:inline-flex;background:#087ac5;color:#fff;padding:10px 14px;border-radius:9px;text-decoration:none;font-weight:700;margin-bottom:18px}
.user-child-table-wrap{overflow:auto;border:1px solid #e1eaf4;border-radius:12px}.user-child-card table{width:100%;border-collapse:collapse;min-width:780px}.user-child-card th,.user-child-card td{padding:15px 13px;text-align:left;border-bottom:1px solid #e8eef5}.user-child-card th{background:#f4f8fc;color:#637791;font-size:12px;letter-spacing:.04em;text-transform:uppercase}.user-child-card tbody tr:hover{background:#f8fbff}
.user-child-info{display:flex;align-items:center;gap:12px}.user-child-photo{width:44px;height:44px;border-radius:50%;object-fit:cover;background:#edf4fb}.user-child-name{font-weight:700;color:#173d67}.user-child-id{display:block;margin-top:4px;color:#8793a3;font-size:12px}
.user-child-actions{display:flex;gap:7px;align-items:center;flex-wrap:wrap}.user-child-view{background:#e8f2ff;color:#1762b3}.user-child-edit{background:#fff3d9;color:#9b6400}.user-child-empty{text-align:center;padding:35px;color:#71839a}.user-child-alert{padding:12px 15px;border-radius:10px;margin:12px 0}.user-child-alert.ok{background:#e8f8ef;color:#187343}.user-child-alert.err{background:#fff0f0;color:#b42318}
@media(max-width:650px){.user-child-card{padding:17px}.user-child-search{flex-direction:column}.user-child-search button,.user-child-search a{display:block;text-align:center}}
@media print{.user-child-search,.user-child-actions,.no-print,.sidenav{display:none!important}.user-child-card{box-shadow:none;border:0;margin:0;padding:0}}
</style>
<section class="card user-child-card">
  <div class="user-child-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="3.2"/><circle cx="17" cy="9" r="2.6"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg><h2>Child Information</h2></div>
  <p class="user-child-sub">View and manage your children's information.</p>
  <c:if test="${not empty param.msg}"><div class="user-child-alert ok"><c:out value="${param.msg}"/></div></c:if>
  <c:if test="${not empty param.err}"><div class="user-child-alert err"><c:out value="${param.err}"/></div></c:if>
  <a class="user-child-add" href="${pageContext.request.contextPath}/user/child?action=new">+ Add Child</a>
  <form class="user-child-search" method="get" action="${pageContext.request.contextPath}/user/child">
    <input type="hidden" name="action" value="list">
    <input type="text" name="q" placeholder="Search by child name..." value="<c:out value='${q}'/>" aria-label="Search child name">
    <button type="submit">Search</button><a class="user-child-clear" href="${pageContext.request.contextPath}/user/child">Clear</a>
  </form>
  <div class="user-child-table-wrap"><table><thead><tr><th>Child</th><th>Gender</th><th>Date of Birth</th><th>Phone</th><th>Actions</th></tr></thead><tbody>
  <c:forEach var="child" items="${children}"><tr>
    <td><div class="user-child-info"><c:choose><c:when test="${not empty child.photo}"><img class="user-child-photo" src="${pageContext.request.contextPath}/gallery-image/${fn:escapeXml(child.photo)}" alt="Child photo"></c:when><c:otherwise><div class="user-child-photo"></div></c:otherwise></c:choose><div><strong class="user-child-name"><c:out value="${child.firstName}"/></strong><span class="user-child-id">ID: <c:out value="${child.childId}"/></span></div></div></td>
    <td><c:out value="${child.gender}"/></td><td><c:out value="${child.dob}"/></td><td><c:out value="${child.phone}"/></td>
    <td><div class="user-child-actions"><a class="btn user-child-view" href="${pageContext.request.contextPath}/user/child?action=view&amp;id=${fn:escapeXml(child.childId)}">View</a><a class="btn user-child-edit" href="${pageContext.request.contextPath}/user/child?action=edit&amp;id=${fn:escapeXml(child.childId)}">Edit</a></div></td>
  </tr></c:forEach>
  <c:if test="${empty children}"><tr><td colspan="5" class="user-child-empty">No child records found.</td></tr></c:if>
  </tbody></table></div>
</section>
<jsp:include page="/includes/footer.jsp"/>
