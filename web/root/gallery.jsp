
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.babycare.dao.PublicGalleryDAO,com.babycare.model.PublicGalleryPhoto,java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<%
    List<PublicGalleryPhoto> publicPhotos;

    try {
        publicPhotos = new PublicGalleryDAO().findPublished();
        request.setAttribute("publicPhotos", publicPhotos);
    } catch (Exception ex) {
        throw new javax.servlet.ServletException("Unable to load public gallery", ex);
    }
%>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Gallery"/>
</jsp:include>

<style>

    /* ================================
       PUBLIC GALLERY
    ================================= */

    .public-gallery-page {
        max-width: 1250px;
        margin: 22px auto;
        padding: 24px;
        background: #ffffff;
        border: 1px solid #d9e8f8;
        border-radius: 22px;
        box-shadow: 0 8px 25px rgba(40,80,120,0.08);
    }

    .public-gallery-header {
        text-align: center;
        padding: 28px 12px 24px;
    }

    .gallery-badge {
        display: inline-block;
        padding: 8px 17px;
        border-radius: 30px;
        background: #e8f5ff;
        border: 1px solid #c8e5ff;
        color: #087fbd;
        font-size: 13px;
        font-weight: 700;
        margin-bottom: 14px;
    }

    .public-gallery-title {
        margin: 0;
        font-size: 32px;
        font-weight: 800;
        color: #16385f;
    }

    .public-gallery-title span {
        color: #159bd0;
    }

    .public-gallery-description {
        max-width: 750px;
        margin: 14px auto 0;
        color: #6883a5;
        font-size: 15px;
        line-height: 1.8;
    }

    .public-gallery-divider {
        height: 1px;
        background: #d8e8f8;
        margin: 10px 0 26px;
    }

    /* Gallery Grid */

    .public-gallery-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 22px;
    }

    /* Photo Card */

    .public-gallery-card {
        background: #ffffff;
        border: 1px solid #d7e7f8;
        border-radius: 18px;
        overflow: hidden;
        transition: transform .25s ease,
                    box-shadow .25s ease,
                    border-color .25s ease;
    }

    .public-gallery-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 28px rgba(40,80,120,0.12);
        border-color: #b9dcf8;
    }

    .public-gallery-image-wrapper {
        width: 100%;
        height: 260px;
        overflow: hidden;
        background: #edf6ff;
    }

    .public-gallery-image {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
        transition: transform .4s ease;
    }

    .public-gallery-card:hover .public-gallery-image {
        transform: scale(1.04);
    }

    .public-gallery-content {
        padding: 18px;
    }

    .public-gallery-card-title {
        margin: 0 0 9px;
        color: #1176b7;
        font-size: 17px;
        font-weight: 800;
    }

    .public-gallery-card-caption {
        margin: 0;
        color: #6883a5;
        font-size: 14px;
        line-height: 1.7;
        overflow-wrap: anywhere;
    }

    /* Empty Gallery */

    .public-gallery-empty {
        text-align: center;
        padding: 60px 20px;
        border: 1px dashed #c8dff4;
        border-radius: 18px;
        background: #f7fbff;
    }

    .public-gallery-empty h3 {
        color: #16385f;
        margin-bottom: 10px;
    }

    .public-gallery-empty p {
        color: #6883a5;
        line-height: 1.7;
    }

    /* Responsive */

    @media(max-width: 950px) {
        .public-gallery-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .public-gallery-image-wrapper {
            height: 240px;
        }
    }

    @media(max-width: 600px) {
        .public-gallery-page {
            margin: 12px;
            padding: 14px;
            border-radius: 18px;
        }

        .public-gallery-header {
            padding: 22px 6px;
        }

        .public-gallery-title {
            font-size: 24px;
        }

        .public-gallery-description {
            font-size: 14px;
        }

        .public-gallery-grid {
            grid-template-columns: 1fr;
            gap: 16px;
        }

        .public-gallery-image-wrapper {
            height: 240px;
        }

        .public-gallery-content {
            padding: 16px;
        }
    }

</style>

<div class="public-gallery-page">

    <!-- Gallery Header -->

    <div class="public-gallery-header">

        <div class="gallery-badge">
            Photo Gallery
        </div>

        <h2 class="public-gallery-title">
            Our <span>Gallery</span>
        </h2>

        <p class="public-gallery-description">
            A collection of precious little moments, smiles and memories.
            Explore beautiful moments that celebrate care, happiness
            and the wonderful journey of childhood.
        </p>

    </div>

    <div class="public-gallery-divider"></div>

    <!-- Gallery Content -->

    <c:choose>

        <c:when test="${not empty publicPhotos}">

            <div class="public-gallery-grid">

                <c:forEach var="photo" items="${publicPhotos}">

                    <article class="public-gallery-card">

                        <div class="public-gallery-image-wrapper">

                            <img
                                class="public-gallery-image"
                                src="${ctx}/gallery-image/${photo.imagePath}"
                                alt="<c:out value='${photo.title}'/>"
                                loading="lazy"
                                onerror="this.style.display='none'"
                            >

                        </div>

                        <div class="public-gallery-content">

                            <h3 class="public-gallery-card-title">
                                <c:out value="${photo.title}"/>
                            </h3>

                            <c:if test="${not empty photo.caption}">

                                <p class="public-gallery-card-caption">
                                    <c:out value="${photo.caption}"/>
                                </p>

                            </c:if>

                        </div>

                    </article>

                </c:forEach>

            </div>

        </c:when>

        <c:otherwise>

            <div class="public-gallery-empty">

                <h3>Beautiful Moments Coming Soon</h3>

                <p>
                    Our gallery is getting ready to share
                    lovely moments and memories.
                </p>

            </div>

        </c:otherwise>

    </c:choose>

</div>

<jsp:include page="/includes/footer.jsp"/>
