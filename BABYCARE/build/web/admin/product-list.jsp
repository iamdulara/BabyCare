<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Food & Products"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<style>
.fp-card{padding:26px 30px;border:1px solid #dce7f5;border-radius:18px;background:#fff;box-shadow:0 5px 18px rgba(20,55,95,.06);margin:18px 0 26px}
.fp-heading{display:flex;align-items:center;gap:14px}.fp-heading svg{width:32px;height:32px;stroke:#087ac5;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}.fp-heading h2{margin:0;font-size:25px}
.fp-sub{color:#647b98;margin:8px 0 22px}.fp-toolbar{display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;margin-bottom:18px}.fp-add{display:inline-flex;padding:11px 16px;border-radius:10px;background:#087ac5;color:#fff;text-decoration:none;font-weight:700}.fp-table-wrap{overflow-x:auto;border:1px solid #e1eaf5;border-radius:12px}.fp-card table{width:100%;border-collapse:collapse;min-width:760px}.fp-card th{background:#eaf4fc;color:#234b75;text-align:left;padding:13px}.fp-card td{padding:13px;border-bottom:1px solid #e7eef7}.fp-card tr:last-child td{border-bottom:0}.fp-card tbody tr:hover{background:#f6faff}.fp-actions{display:flex;align-items:center;gap:8px;flex-wrap:wrap}.fp-actions a{color:#087ac5;font-weight:700;text-decoration:none}.fp-actions .btn-danger{background:#dc3545;color:#fff;border:0;border-radius:8px;padding:8px 11px}.fp-empty{text-align:center;padding:24px;color:#647b98}
@media(max-width:700px){.fp-card{padding:18px}.fp-heading h2{font-size:22px}}
</style>
<section class="fp-card">
  <div class="fp-heading"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 3h12l2 5H4zM5 8v13h14V8M9 12h6M9 16h6"/></svg><h2>Food &amp; Products</h2></div>
  <p class="fp-sub">Manage food, hygiene and baby-care products in the catalogue.</p>
  <div class="fp-toolbar"><span>Product catalogue</span><a class="fp-add" href="${pageContext.request.contextPath}/admin/product?action=new">+ Add Product</a></div>
  <div class="fp-table-wrap"><table><thead><tr><th>Name</th><th>Type</th><th>Brand</th><th>Quantity</th><th>Details</th><th>Actions</th></tr></thead><tbody>
  <c:forEach items="${products}" var="p"><tr><td><strong><c:out value="${p.name}"/></strong></td><td><c:out value="${p.type}"/></td><td><c:out value="${p.brand}"/></td><td><c:out value="${p.quantity}"/></td><td><c:out value="${p.details}"/></td><td><div class="fp-actions"><a href="${pageContext.request.contextPath}/admin/product?action=edit&amp;id=${fn:escapeXml(p.productId)}">Edit</a><form method="post" action="${pageContext.request.contextPath}/admin/product" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<c:out value='${p.productId}'/>"><button type="submit" class="btn-danger" onclick="return confirm('Delete this product?')">Delete</button></form></div></td></tr></c:forEach>
  <c:if test="${empty products}"><tr><td colspan="6" class="fp-empty">No products found.</td></tr></c:if>
  </tbody></table></div>
</section>
<jsp:include page="/includes/footer.jsp"/>
