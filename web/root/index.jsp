
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Home"/>
</jsp:include>

<style>
    .welcome-home {
        max-width: 1250px;
        margin: 28px auto;
        padding: 25px;
        background: #fff;
        border: 1px solid #dce9f8;
        border-radius: 22px;
        box-shadow: 0 8px 28px rgba(36, 83, 130, .07);
    }

    .welcome-hero {
        display: grid;
        grid-template-columns: 1.05fr .95fr;
        align-items: center;
        gap: 35px;
        padding: 24px;
        background: linear-gradient(135deg, #f2f9ff, #ffffff);
        border-radius: 20px;
    }

    .welcome-content {
        padding: 15px;
    }

    .welcome-label {
        display: inline-block;
        color: #138ac5;
        background: #e5f4ff;
        border: 1px solid #cce8fa;
        padding: 8px 14px;
        border-radius: 30px;
        font-size: 13px;
        font-weight: 700;
        letter-spacing: .4px;
        margin-bottom: 18px;
    }

    .welcome-title {
        font-size: 38px;
        line-height: 1.35;
        color: #16385f;
        font-weight: 800;
        margin: 0 0 16px;
    }

    .welcome-title span {
        color: #169bd2;
    }

    .welcome-description {
        font-size: 16px;
        line-height: 1.9;
        color: #6b829e;
        max-width: 550px;
        margin-bottom: 24px;
    }

    .welcome-actions {
        display: flex;
        gap: 12px;
        flex-wrap: wrap;
    }

    .welcome-btn {
        display: inline-block;
        padding: 14px 24px;
        border-radius: 12px;
        text-decoration: none !important;
        font-size: 15px;
        font-weight: 700;
        transition: .25s;
    }

    .welcome-btn-primary {
        background: linear-gradient(135deg, #168bc7, #12a7d7);
        color: #fff !important;
        box-shadow: 0 5px 14px rgba(20, 140, 200, .2);
    }

    .welcome-btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 18px rgba(20, 140, 200, .25);
    }

    .welcome-btn-secondary {
        color: #164879 !important;
        background: #e7f2fc;
        border: 1px solid #c9e0f5;
    }

    .welcome-btn-secondary:hover {
        background: #d8ebfb;
    }

    .welcome-image {
        height: 390px;
        overflow: hidden;
        border-radius: 18px;
        background: #edf6ff;
    }

    .welcome-image img {
        width: 100%;
        height: 100%;
        display: block;
        object-fit: cover;
        object-position: center;
    }

    .welcome-divider {
        height: 1px;
        background: #dce9f8;
        margin: 30px 0;
    }

    .welcome-highlights {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 20px;
    }

    .welcome-highlight {
        display: flex;
        align-items: flex-start;
        gap: 15px;
        padding: 20px 18px;
        background: #fff;
        border: 1px solid #dce9f8;
        border-radius: 16px;
        transition: .25s;
    }

    .welcome-highlight:hover {
        transform: translateY(-3px);
        box-shadow: 0 7px 18px rgba(40, 80, 120, .07);
    }

    .welcome-icon {
        width: 48px;
        min-width: 48px;
        height: 48px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 14px;
        background: #e9f5ff;
        color: #138bc7;
        font-size: 23px;
    }

    .welcome-highlight h3 {
        margin: 2px 0 8px;
        color: #176ba4;
        font-size: 17px;
    }

    .welcome-highlight p {
        margin: 0;
        font-size: 14px;
        line-height: 1.7;
        color: #7087a2;
    }

    .welcome-bottom {
        text-align: center;
        padding: 22px 10px 4px;
    }

    .welcome-bottom p {
        font-size: 15px;
        line-height: 1.8;
        color: #6b829e;
        margin: 0;
    }

    @media(max-width: 900px) {
        .welcome-hero {
            grid-template-columns: 1fr;
        }

        .welcome-image {
            height: 320px;
        }

        .welcome-title {
            font-size: 32px;
        }

        .welcome-highlights {
            grid-template-columns: 1fr;
        }
    }

    @media(max-width: 600px) {
        .welcome-home {
            margin: 12px;
            padding: 12px;
            border-radius: 16px;
        }

        .welcome-hero {
            padding: 12px;
            gap: 20px;
        }

        .welcome-content {
            padding: 10px;
        }

        .welcome-title {
            font-size: 27px;
        }

        .welcome-description {
            font-size: 14px;
        }

        .welcome-image {
            height: 240px;
        }

        .welcome-btn {
            width: 100%;
            text-align: center;
            box-sizing: border-box;
        }

        .welcome-highlight {
            padding: 16px;
        }
    }
</style>

<div class="welcome-home">

    <!-- Main Hero -->
    <section class="welcome-hero">

        <div class="welcome-content">

            <div class="welcome-label">
                Welcome to Baby Care
            </div>

            <h1 class="welcome-title">
                A Little Care,<br>
                A Better <span>Growing Journey.</span>
            </h1>

            <p class="welcome-description">
                Every childhood moment matters.
                Baby Care helps parents keep important information,
                health records and precious childhood memories
                organised in one simple place.
            </p>

            <div class="welcome-actions">

                <a class="welcome-btn welcome-btn-primary"
                   href="${ctx}/root/signup.jsp">
                    Get Started
                </a>

                <a class="welcome-btn welcome-btn-secondary"
                   href="${ctx}/root/login.jsp">
                    Sign In
                </a>

            </div>

        </div>

        <div class="welcome-image">
            <img src="${ctx}/assets/baby-images/BabyCare Mother and Baby Smile.png"
                 alt="Mother and baby">
        </div>

    </section>

    <!-- Highlights -->
    <div class="welcome-divider"></div>

    <section class="welcome-highlights">

        <div class="welcome-highlight">

            <div class="welcome-icon">
                ♡
            </div>

            <div>
                <h3>Child Information</h3>
                <p>
                    Keep your child's profile, personal details
                    and important information organised.
                </p>
            </div>

        </div>

        <div class="welcome-highlight">

            <div class="welcome-icon">
                ✚
            </div>

            <div>
                <h3>Health Records</h3>
                <p>
                    Maintain illness history, medical details
                    and related health information.
                </p>
            </div>

        </div>

        <div class="welcome-highlight">

            <div class="welcome-icon">
                ♡
            </div>

            <div>
                <h3>Memories &amp; Activities</h3>
                <p>
                    Organise childhood events, friends
                    and memorable moments.
                </p>
            </div>

        </div>

    </section>

    <div class="welcome-divider"></div>

    <div class="welcome-bottom">
        <p>
            A simple, caring space for parents to organise
            their child's information and childhood journey.
        </p>
    </div>

</div>

<jsp:include page="/includes/footer.jsp"/>
