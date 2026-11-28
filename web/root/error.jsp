<%@ page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="Error"/></jsp:include>
<div class="card card-narrow">
    <h2>Something went wrong</h2>
    <p class="hint">The request could not be completed. Please go back and try again.</p>
    <p><a class="btn" href="${pageContext.request.contextPath}/root/index.jsp">Go to Home</a></p>
</div>
<jsp:include page="/includes/footer.jsp"/>