
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Gallery"/></jsp:include>

<div class="website-page-card">
    <h2 class="website-title-with-icon"><svg class="page-title-icon" viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="3" width="18" height="18" rx="3"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="m21 15-5-5L5 21"/></svg><span>Photo Gallery</span></h2>
    <p class="hint">Photos and media items about baby care activities.</p>
    <div class="gallery">
        <c:forEach var="img" items="a,b,c,m,n,2,3,4,5">
            <figure>
                <img src="${ctx}/assets/img/${img}.jpg" alt="Baby care activity">
                <figcaption>Baby Care Activity</figcaption>
            </figure>
        </c:forEach>
    </div>
</div>

<jsp:include page="/includes/footer.jsp"/>
