<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Food & Products"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/user-nav.jsp"/></div>
<style>
.fp-card{padding:26px 30px;border:1px solid #dce7f5;border-radius:18px;background:#fff;box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.fp-heading{display:flex;align-items:center;gap:14px}.fp-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}.fp-heading h2{margin:0;font-size:25px}.fp-sub{color:#647b98;margin:8px 0 22px}.fp-table-wrap{overflow-x:auto;border:1px solid #e1eaf5;border-radius:12px}.fp-card table{width:100%;border-collapse:collapse;min-width:650px}.fp-card th{background:#eaf4fc;color:#234b75;text-align:left;padding:13px}.fp-card td{padding:13px;border-bottom:1px solid #e7eef7}.fp-card tr:last-child td{border-bottom:0}.fp-card tbody tr:hover{background:#f6faff}.fp-empty{text-align:center;padding:24px;color:#647b98}@media(max-width:700px){.fp-card{padding:18px}.fp-heading h2{font-size:22px}}
</style>
<section class="fp-card">
  <div class="fp-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 3h12l2 5H4zM5 8v13h14V8M9 12h6M9 16h6"/></svg><h2>Food &amp; Products</h2></div>
  <p class="fp-sub">Browse food, hygiene and baby-care products available in the catalogue.</p>
  <div class="fp-table-wrap"><table><thead><tr><th>Name</th><th>Type</th><th>Brand</th><th>Available</th><th>Details</th></tr></thead><tbody>
  <c:forEach items="${products}" var="p"><tr><td><strong><c:out value="${p.name}"/></strong></td><td><c:out value="${p.type}"/></td><td><c:out value="${p.brand}"/></td><td><c:out value="${p.quantity}"/></td><td><c:out value="${p.details}"/></td></tr></c:forEach>
  <c:if test="${empty products}"><tr><td colspan="5" class="fp-empty">No products available.</td></tr></c:if>
  </tbody></table></div>
</section>
<jsp:include page="/includes/footer.jsp"/>
