
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Public Gallery Management"/>
</jsp:include>

<div class="sidenav">
    <jsp:include page="/includes/admin-nav.jsp"/>
</div>

<section class="card" style="max-width:1100px;margin:24px auto;padding:24px">
    <h2>Public Website Gallery Management</h2>
    <p class="hint">Manage only website-public gallery entries. Parent private gallery is separate.</p>

    <c:if test="${param.updated eq '1'}">
        <p style="color:green">Gallery record updated.</p>
    </c:if>

    <c:if test="${param.uploaded eq '1'}">
        <p style="color:green">Image uploaded. It is hidden until you publish it.</p>
    </c:if>

    <h3>Upload a new public image</h3>

    <form method="post"
          action="${pageContext.request.contextPath}/admin/public-gallery-upload"
          enctype="multipart/form-data"
          style="border:1px solid #ccc;padding:16px;margin-bottom:24px">

        <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

        <label>Title</label>
        <input name="title" maxlength="150" required style="width:100%;box-sizing:border-box">

        <label>Caption</label>
        <textarea name="caption" rows="3" style="width:100%;box-sizing:border-box"></textarea>

        <label>Image (JPEG or PNG; max 5 MB)</label>
        <input type="file" name="photo" accept="image/jpeg,image/png" required>

        <button type="submit">Upload image</button>
    </form>

    <div style="overflow-x:auto">
        <table class="data" style="width:100%">
            <thead>
                <tr>
                    <th>Image</th>
                    <th>Title / Caption</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach items="${publicGalleryPhotos}" var="p">
                    <tr>
                        <td style="min-width:140px">

                            <c:set var="adminImagePath" value="${p.imagePath}"/>

                            <c:if test="${fn:startsWith(adminImagePath, 'uploads/')}">
                                <c:set var="adminImagePath"
                                       value="${fn:substring(adminImagePath, 8, fn:length(adminImagePath))}"/>
                            </c:if>

                            <img src="${pageContext.request.contextPath}/gallery-image/<c:out value='${adminImagePath}'/>"
                                 alt="Gallery image"
                                 style="max-width:130px;max-height:100px;object-fit:cover"
                                 onerror="this.style.display='none'">

                            <div>
                                <small><c:out value="${p.imagePath}"/></small>
                            </div>
                        </td>

                        <td style="min-width:240px">
                            <form method="post" action="${pageContext.request.contextPath}/admin/public-gallery">

                                <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
                                <input type="hidden" name="action" value="saveDetails">
                                <input type="hidden" name="id" value="${p.publicGalleryId}">

                                <label>Title</label>
                                <input name="title"
                                       maxlength="150"
                                       required
                                       value="<c:out value='${p.title}'/>"
                                       style="width:100%;box-sizing:border-box">

                                <label>Caption</label>
                                <textarea name="caption"
                                          rows="3"
                                          style="width:100%;box-sizing:border-box"><c:out value="${p.caption}"/></textarea>

                                <button type="submit">Save title/caption</button>
                            </form>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${p.published}">
                                    <span style="color:green">Published</span>
                                </c:when>
                                <c:otherwise>
                                    <span>Hidden</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td style="min-width:130px">

                            <form method="post"
                                  action="${pageContext.request.contextPath}/admin/public-gallery"
                                  style="margin-bottom:8px">

                                <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
                                <input type="hidden" name="id" value="${p.publicGalleryId}">

                                <input type="hidden"
                                       name="action"
                                       value="${p.published ? 'hide' : 'publish'}">

                                <button type="submit">
                                    <c:choose>
                                        <c:when test="${p.published}">Hide</c:when>
                                        <c:otherwise>Publish</c:otherwise>
                                    </c:choose>
                                </button>
                            </form>

                            <form method="post"
                                  action="${pageContext.request.contextPath}/admin/public-gallery"
                                  onsubmit="return confirm('Delete this public gallery record?');">

                                <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
                                <input type="hidden" name="id" value="${p.publicGalleryId}">
                                <input type="hidden" name="action" value="delete">

                                <button type="submit" style="color:#b00020">Delete record</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty publicGalleryPhotos}">
                    <tr>
                        <td colspan="4">
                            No public gallery records yet. Use the upload form above to add an image.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</section>
