<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Add / Update Product"/></jsp:include>
<div class="sidenav"><jsp:include page="/includes/admin-nav.jsp"/></div>
<section class="card">
<div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap"><div><h2>Add / Update Product</h2><p class="hint">Baby Care Management System</p></div></div>
<form method="post" action="${pageContext.request.contextPath}/admin/product"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="action" value="${empty product.productId ? 'insert' : 'update'}"><input type="hidden" name="productId" value="${product.productId}"><label>Product Name</label><input name="name" required value="${product.name}"><label>Type</label><select name="type"><option>Diet</option><option>Hygiene</option><option>Medicine</option></select><label>Brand</label><input name="brand" required value="${product.brand}"><label>Quantity</label><input type="number" min="0" name="quantity" required value="${product.quantity}"><label>Details</label><textarea name="details" required>${product.details}</textarea><button class="btn">Save Product</button></form>
</section>
<jsp:include page="/includes/footer.jsp"/>