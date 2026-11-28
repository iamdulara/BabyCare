<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
</main>
<c:choose>
<c:when test="${not empty sessionScope.loginUser}">
<footer class="app-footer">© 2026 Baby Care System <span>•</span> IGNOU MCSP-232</footer>
</section>
</div>
</c:when>
<c:otherwise>
<footer class="sitefooter">&copy; 2026 Baby Care System &nbsp;|&nbsp; IGNOU MCSP-232</footer>
</c:otherwise>
</c:choose>
<script src="${pageContext.request.contextPath}/assets/js/validation.jsp"></script>
<script src="${pageContext.request.contextPath}/assets/js/app-shell.js"></script>
</body>
</html>
