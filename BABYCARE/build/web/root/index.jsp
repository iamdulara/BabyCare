
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Home"/>
</jsp:include>

<style>
    .home-main {
        max-width: 1250px;
        margin: 22px auto;
        padding: 18px;
        background: #ffffff;
        border: 1px solid #d9e8f8;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(40,80,120,0.08);
    }

    .home-hero {
        width: 100%;
        height: 390px;
        position: relative;
        overflow: hidden;
        border-radius: 16px;
        background: #eff7ff;
    }

    .home-hero img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        object-position: center;
        display: block;
    }

    .hero-caption {
        text-align: center;
        color: #1594d0;
        font-size: 26px;
        font-weight: 800;
        margin: 12px 0 4px;
        min-height: 36px;
        transition: opacity .4s ease;
    }

    .home-heading {
        text-align: center;
        color: #16385f;
        font-size: 25px;
        font-weight: 800;
        margin: 12px 0;
    }

    .home-divider {
        height: 1px;
        background: #d8e8f8;
        margin: 14px 0;
    }

    .home-description {
        text-align: center;
        color: #6883a5;
        font-size: 15px;
        line-height: 1.7;
        margin: 12px auto 18px;
        max-width: 1000px;
    }

    .home-features {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 16px;
        margin-top: 15px;
    }

    .home-feature {
        padding: 18px;
        border: 1px solid #d7e7f8;
        border-radius: 16px;
        background: #fff;
        box-shadow: 0 5px 14px rgba(40,80,120,0.06);
    }

    .home-feature h3 {
        margin: 0 0 9px;
        color: #1176b7;
        font-size: 17px;
    }

    .home-feature p {
        margin: 0;
        color: #6883a5;
        font-size: 14px;
        line-height: 1.6;
    }

    .home-buttons {
        text-align: center;
        margin: 22px 0 8px;
    }

    .home-buttons a {
        display: inline-block;
        padding: 13px 25px;
        border-radius: 12px;
        text-decoration: none;
        font-weight: 700;
        margin: 4px;
    }

    .home-primary {
        background: linear-gradient(135deg,#2789c5,#12a2d4);
        color: #fff !important;
        box-shadow: 0 5px 14px rgba(30,130,190,.2);
    }

    .home-secondary {
        background: #e0edf9;
        color: #174a78 !important;
        border: 1px solid #bdd8f0;
    }

    @media(max-width:850px) {
        .home-main {
            margin: 12px;
            padding: 12px;
        }

        .home-hero {
            height: 300px;
        }

        .home-features {
            grid-template-columns: 1fr;
        }
    }

    @media(max-width:600px) {
        .home-hero {
            height: 230px;
        }

        .hero-caption {
            font-size: 21px;
        }

        .home-heading {
            font-size: 21px;
        }
    }
</style>

<div class="home-main">

    <!-- Main Baby Care Image -->
    <div class="home-hero">
        <img src="${ctx}/assets/baby-images/BabyCare Mother and Baby Smile.png"
             alt="Baby Care Mother and Baby">
    </div>

    <!-- Animated text -->
    <div class="hero-caption" id="babyAnimatedWord">
        Baby Health
    </div>

    <h2 class="home-heading">
        Early Learning And Baby Care
    </h2>

    <div class="home-divider"></div>

    <p class="home-description">
        A caring and secure platform to keep your child's important information,
        health records, activities and memories organised in one place.
    </p>

    <!-- Feature Cards -->
    <div class="home-features">

        <div class="home-feature">
            <h3>Child Records</h3>
            <p>
                Complete profile, photo and contact details
                for your child's information.
            </p>
        </div>

        <div class="home-feature">
            <h3>Illness History</h3>
            <p>
                Maintain doctor, hospital, illness and treatment records.
            </p>
        </div>

        <div class="home-feature">
            <h3>Events &amp; Friends</h3>
            <p>
                Organise birthdays, events, guests and friend contacts.
            </p>
        </div>

    </div>

    <!-- Buttons -->
    <div class="home-buttons">
        <a class="home-primary" href="${ctx}/root/signup.jsp">
            Get Started
        </a>

        <a class="home-secondary" href="${ctx}/root/login.jsp">
            Sign In
        </a>
    </div>

</div>

<script>
(function () {
    var words = [
        "Baby Health",
        "Baby Nutrition",
        "Baby Activities",
        "Baby Care"
    ];

    var index = 0;
    var element = document.getElementById("babyAnimatedWord");

    if (!element) return;

    setInterval(function () {
        element.style.opacity = "0";

        setTimeout(function () {
            index = (index + 1) % words.length;
            element.textContent = words[index];
            element.style.opacity = "1";
        }, 400);

    }, 2500);
})();
</script>

<jsp:include page="/includes/footer.jsp"/>
