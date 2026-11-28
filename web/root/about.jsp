
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="About Us"/>
</jsp:include>

<style>
/* ==========================================
   BABY CARE ABOUT PAGE
   Scoped CSS - Does not affect other pages
   ========================================== */

.about-page {
    max-width: 1250px;
    margin: 22px auto;
    padding: 22px;
    background: #ffffff;
    border: 1px solid #d9e8f8;
    border-radius: 22px;
    box-shadow: 0 8px 28px rgba(40, 80, 120, 0.08);
    box-sizing: border-box;
}

.about-page * {
    box-sizing: border-box;
}

/* HERO */

.about-hero {
    display: grid;
    grid-template-columns: 1.05fr 0.95fr;
    align-items: center;
    gap: 30px;
    min-height: 310px;
    padding: 28px 32px;
    border-radius: 20px;
    background: linear-gradient(135deg, #f0f8ff, #e6f3ff);
    overflow: hidden;
}

.about-hero-content {
    padding: 8px 0;
}

.about-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 9px 16px;
    border: 1px solid #c5e4ff;
    border-radius: 30px;
    background: #e3f3ff;
    color: #087fcb;
    font-size: 13px;
    font-weight: 700;
    margin-bottom: 18px;
}

.about-badge svg {
    width: 17px;
    height: 17px;
    fill: none;
    stroke: currentColor;
    stroke-width: 2;
}

.about-hero h1 {
    font-size: 38px;
    line-height: 1.2;
    font-weight: 800;
    color: #163b68;
    margin: 0 0 18px;
}

.about-hero h1 span {
    color: #1599d4;
}

.about-hero p {
    font-size: 16px;
    line-height: 1.8;
    color: #607d9f;
    margin: 0;
    max-width: 580px;
}

.about-hero-image {
    height: 300px;
    position: relative;
    display: flex;
    justify-content: center;
    align-items: center;
}

.about-hero-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    border-radius: 18px;
    display: block;
}

/* SECTION TITLE */

.about-section-title {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 18px;
    margin: 32px 0 24px;
    text-align: center;
}

.about-section-title .line {
    flex: 1;
    height: 1px;
    background: #d8e8f8;
}

.about-section-title h2 {
    color: #163b68;
    font-size: 27px;
    font-weight: 800;
    margin: 0;
}

/* WHAT WE DO */

.about-what-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 16px;
}

.about-what-card {
    display: flex;
    align-items: flex-start;
    gap: 15px;
    padding: 20px 17px;
    border: 1px solid #d8e8f8;
    border-radius: 18px;
    background: #ffffff;
    transition: transform .2s ease, box-shadow .2s ease;
}

.about-what-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(40, 80, 120, 0.08);
}

.about-icon-box {
    min-width: 65px;
    width: 65px;
    height: 65px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 18px;
    background: #eaf5ff;
    color: #078bd0;
}

.about-icon-box svg {
    width: 32px;
    height: 32px;
    fill: none;
    stroke: currentColor;
    stroke-width: 1.8;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.about-what-card h3 {
    font-size: 16px;
    font-weight: 800;
    color: #163b68;
    margin: 4px 0 10px;
}

.about-what-card p {
    color: #6883a5;
    font-size: 14px;
    line-height: 1.65;
    margin: 0;
}

/* LOWER SECTION */

.about-bottom {
    display: grid;
    grid-template-columns: 0.95fr 1.05fr;
    gap: 28px;
    margin-top: 30px;
    padding-top: 28px;
    border-top: 1px solid #d8e8f8;
}

/* MISSION */

.about-mission {
    position: relative;
    overflow: hidden;
    padding: 25px;
    border-radius: 20px;
    background: linear-gradient(135deg, #eef7ff, #e0f1ff);
}

.about-mission-content {
    position: relative;
    z-index: 1;
}

.about-mission-heading {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-bottom: 16px;
}

.about-mission-heading h2 {
    color: #163b68;
    font-size: 24px;
    font-weight: 800;
    margin: 0;
}

.about-mission-icon {
    width: 55px;
    height: 55px;
    min-width: 55px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #d9efff;
    border-radius: 50%;
    color: #078bd0;
}

.about-mission-icon svg {
    width: 29px;
    height: 29px;
    fill: none;
    stroke: currentColor;
    stroke-width: 2;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.about-mission p {
    color: #607d9f;
    font-size: 15px;
    line-height: 1.8;
    margin: 0;
}

/* WHY CHOOSE */

.about-why {
    padding: 10px 6px;
}

.about-why-heading {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-bottom: 20px;
}

.about-why-heading h2 {
    color: #163b68;
    font-size: 24px;
    font-weight: 800;
    margin: 0;
}

.about-why-icon {
    width: 55px;
    height: 55px;
    min-width: 55px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #e8f4ff;
    border-radius: 50%;
    color: #078bd0;
}

.about-why-icon svg {
    width: 30px;
    height: 30px;
    fill: none;
    stroke: currentColor;
    stroke-width: 2;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.about-benefits {
    list-style: none;
    padding: 0;
    margin: 0;
}

.about-benefits li {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    color: #607d9f;
    font-size: 15px;
    line-height: 1.65;
    margin-bottom: 13px;
}

.about-check {
    width: 23px;
    height: 23px;
    min-width: 23px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: #159bd8;
    color: white;
    font-size: 14px;
    font-weight: bold;
    margin-top: 1px;
}

/* RESPONSIVE */

@media(max-width:1050px) {
    .about-what-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .about-hero {
        grid-template-columns: 1fr 1fr;
    }

    .about-hero h1 {
        font-size: 32px;
    }
}

@media(max-width:800px) {
    .about-page {
        margin: 14px;
        padding: 14px;
    }

    .about-hero {
        grid-template-columns: 1fr;
        padding: 22px;
    }

    .about-hero-image {
        height: 260px;
    }

    .about-bottom {
        grid-template-columns: 1fr;
    }
}

@media(max-width:600px) {
    .about-page {
        margin: 10px;
        padding: 10px;
        border-radius: 16px;
    }

    .about-hero {
        padding: 18px;
        gap: 18px;
    }

    .about-hero h1 {
        font-size: 29px;
    }

    .about-hero p {
        font-size: 14px;
    }

    .about-hero-image {
        height: 220px;
    }

    .about-what-grid {
        grid-template-columns: 1fr;
    }

    .about-what-card {
        padding: 17px;
    }

    .about-section-title h2 {
        font-size: 22px;
    }

    .about-section-title {
        gap: 12px;
        margin: 26px 0 20px;
    }

    .about-mission {
        padding: 20px;
    }

    .about-mission-heading h2,
    .about-why-heading h2 {
        font-size: 21px;
    }

    .about-bottom {
        gap: 22px;
    }
}
</style>

<div class="about-page">

    <!-- HERO -->
    <section class="about-hero">

        <div class="about-hero-content">

            <div class="about-badge">
                <svg viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="9"/>
                    <path d="M12 11v6M12 7h.01"/>
                </svg>
                About Us
            </div>

            <h1>
                About <span>BabyCare</span>
            </h1>

            <p>
                BabyCare is a simple and secure platform designed for
                parents to take better care of their child's health,
                growth, activities and precious memories — all in one place.
            </p>

        </div>

        <div class="about-hero-image">
            <img src="${ctx}/assets/baby-images/BabyCare Mother and Baby Smile.png"
                 alt="Mother caring for her baby">
        </div>

    </section>

    <!-- WHAT WE DO -->
    <div class="about-section-title">
        <div class="line"></div>
        <h2>What We Do</h2>
        <div class="line"></div>
    </div>

    <section class="about-what-grid">

        <!-- CHILD INFORMATION -->
        <div class="about-what-card">

            <div class="about-icon-box">
                <svg viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="8"/>
                    <path d="M9 10h.01M15 10h.01"/>
                    <path d="M9 15c1.5 1.5 4.5 1.5 6 0"/>
                </svg>
            </div>

            <div>
                <h3>Child Information</h3>
                <p>
                    Keep your child's profile, personal details and
                    important records organised.
                </p>
            </div>

        </div>

        <!-- HEALTH -->
        <div class="about-what-card">

            <div class="about-icon-box"
                 style="background:#fff0f5;color:#e74b83;">

                <svg viewBox="0 0 24 24">
                    <path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8L12 21l8.8-8.6a5.5 5.5 0 0 0 0-7.8z"/>
                    <path d="M4 12h4l2-3 3 6 2-3h5"/>
                </svg>

            </div>

            <div>
                <h3>Health Records</h3>
                <p>
                    Maintain illness history, doctor visits, treatment
                    details and health information.
                </p>
            </div>

        </div>

        <!-- EVENTS -->
        <div class="about-what-card">

            <div class="about-icon-box"
                 style="background:#fff7e8;color:#e6a000;">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="5" width="18" height="16" rx="2"/>
                    <path d="M16 3v4M8 3v4M3 10h18"/>
                    <path d="M8 14h2M14 14h2M8 17h2"/>
                </svg>

            </div>

            <div>
                <h3>Events &amp; Activities</h3>
                <p>
                    Organise birthdays, events and special moments
                    of your child.
                </p>
            </div>

        </div>

        <!-- MEMORIES -->
        <div class="about-what-card">

            <div class="about-icon-box"
                 style="background:#f2edff;color:#8155d9;">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="18" height="18" rx="3"/>
                    <circle cx="8.5" cy="8.5" r="1.5"/>
                    <path d="M21 15l-5-5L5 21"/>
                </svg>

            </div>

            <div>
                <h3>Memories Gallery</h3>
                <p>
                    Save and view your child's photos and growing
                    journey at one place.
                </p>
            </div>

        </div>

    </section>

    <!-- MISSION AND BENEFITS -->
    <section class="about-bottom">

        <!-- MISSION -->
        <div class="about-mission">

            <div class="about-mission-content">

                <div class="about-mission-heading">

                    <div class="about-mission-icon">
                        <svg viewBox="0 0 24 24">
                            <circle cx="12" cy="12" r="9"/>
                            <circle cx="12" cy="12" r="5"/>
                            <circle cx="12" cy="12" r="2"/>
                            <path d="M16 8l5-5"/>
                        </svg>
                    </div>

                    <h2>Our Mission</h2>

                </div>

                <p>
                    To make child care easier, organised and more meaningful
                    for every parent with a simple, safe and user-friendly
                    digital platform. We aim to help parents keep their
                    child's important information, health records,
                    activities and memories organised in one place.
                </p>

            </div>

        </div>

        <!-- BENEFITS -->
        <div class="about-why">

            <div class="about-why-heading">

                <div class="about-why-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M12 3l2.8 5.7L21 9.6l-4.5 4.4 1.1 6.2L12 17.3 6.4 20.2l1.1-6.2L3 9.6l6.2-.9L12 3z"/>
                    </svg>
                </div>

                <h2>Why Choose BabyCare?</h2>

            </div>

            <ul class="about-benefits">

                <li>
                    <span class="about-check">✓</span>
                    <span>All child information in one place.</span>
                </li>

                <li>
                    <span class="about-check">✓</span>
                    <span>Simple and easy to use.</span>
                </li>

                <li>
                    <span class="about-check">✓</span>
                    <span>Organised child health and activity records.</span>
                </li>

                <li>
                    <span class="about-check">✓</span>
                    <span>Helps parents manage their child's growth,
                        health and activities.</span>
                </li>

                <li>
                    <span class="about-check">✓</span>
                    <span>Convenient access to important information
                        and childhood memories.</span>
                </li>

            </ul>

        </div>

    </section>

</div>

<jsp:include page="/includes/footer.jsp"/>
