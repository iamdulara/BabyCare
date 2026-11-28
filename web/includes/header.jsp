
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Baby Care | ${param.title}</title>
    <link rel="stylesheet" href="${ctx}/assets/css/style.css">

    <style>
        /* Original Baby Care Logo Alignment */
        .app-sidebar .app-brand.original-logo {
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            justify-content: flex-start !important;
            gap: 10px !important;
            white-space: nowrap;
            text-decoration: none;
        }

        .app-sidebar .app-brand.original-logo .logo-svg {
            width: 42px;
            height: 46px;
            min-width: 42px;
            flex-shrink: 0;
            display: block;
        }

        .app-sidebar .app-brand.original-logo > span {
            display: inline-block;
            white-space: nowrap;
        }

        .brand.original-logo {
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            justify-content: flex-start !important;
            gap: 12px !important;
            white-space: nowrap;
        }

        .brand.original-logo .logo-svg {
            width: 42px;
            height: 45px;
            min-width: 42px;
            flex-shrink: 0;
            display: block;
        }

        /* Slightly compact public website header */
        body.public-body .topbar {
            min-height: 68px;
            padding: 10px 24px !important;
            gap: 12px !important;
            box-sizing: border-box;
        }

        body.public-body .topbar .brand.original-logo {
            gap: 10px !important;
        }

        body.public-body .topbar .brand.original-logo > span {
            line-height: 1.15;
        }

        @media (max-width: 760px) {
            body.public-body .topbar {
                min-height: 62px;
                padding: 9px 14px !important;
                gap: 9px !important;
            }

            .brand.original-logo .logo-svg {
                width: 39px;
                height: 42px;
                min-width: 39px;
            }
        }
    </style>

<style>
.side-menu a.active,.side-menu a[aria-current="page"]{background:#167fc1!important;color:#fff!important;border-radius:10px!important;box-shadow:0 4px 12px rgba(22,127,193,.22)!important}
.side-menu a.active .nav-icon,.side-menu a[aria-current="page"] .nav-icon{color:#fff!important}
.side-menu a.active svg,.side-menu a[aria-current="page"] svg{stroke:#fff!important}
</style>

</head>

<body class="${not empty sessionScope.loginUser ? 'app-body' : 'public-body'}">

<c:choose>

<c:when test="${not empty sessionScope.loginUser}">

<div class="app-shell">

    <aside class="app-sidebar" id="appSidebar">

        <!-- ORIGINAL BABY CARE SHIELD LOGO -->
        <a class="app-brand original-logo"
           href="${ctx}/${sessionScope.loginUser.admin ? 'admin' : 'user'}/home">

            <svg class="logo-svg" viewBox="0 0 800 850"
                 xmlns="http://www.w3.org/2000/svg">

                <defs>
                    <linearGradient id="footBlueSidebar" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0%" stop-color="#0876ad"/>
                        <stop offset="100%" stop-color="#248bc0"/>
                    </linearGradient>

                    <linearGradient id="hexBorderSidebar" x1="0" y1="0" x2="0" y2="1">
                        <stop offset="0%" stop-color="#ffffff"/>
                        <stop offset="100%" stop-color="#c0c4c6"/>
                    </linearGradient>
                </defs>

                <path d="M400 30 L720 220 Q750 240 750 280 L750 610 Q750 650 720 670 L430 800 Q400 815 370 800 L80 670 Q50 650 50 610 L50 280 Q50 240 80 220 Z"
                      fill="url(#hexBorderSidebar)"
                      stroke="#d0d0d0"
                      stroke-width="8"/>

                <path d="M400 85 L675 245 Q695 260 695 285 L695 600 Q695 625 675 640 L420 755 Q400 765 380 755 L125 640 Q105 625 105 600 L105 285 Q105 260 125 245 Z"
                      fill="#ffffff"
                      stroke="#999999"
                      stroke-width="10"/>

                <g stroke="#286783" stroke-width="4"
                   fill="none" stroke-linecap="round">
                    <path d="M220 455 H255 L275 355 L300 520 L325 415 L350 455 H380"/>
                    <path d="M220 315 H335 V400"/>
                    <path d="M220 550 H335 V605"/>
                    <path d="M510 315 H565"/>
                    <path d="M505 435 H585"/>
                    <path d="M505 490 H565"/>
                    <path d="M475 550 H565"/>
                    <path d="M510 260 V315"/>
                    <path d="M510 490 V605"/>
                    <path d="M275 260 V315"/>
                    <path d="M275 550 V605"/>
                    <path d="M220 375 H250"/>
                    <path d="M350 435 H375"/>
                    <path d="M540 375 H560"/>
                    <path d="M450 590 V605"/>
                </g>

                <g fill="url(#footBlueSidebar)">
                    <ellipse cx="365" cy="285" rx="27" ry="33"/>
                    <ellipse cx="425" cy="290" rx="19" ry="25"/>
                    <ellipse cx="468" cy="303" rx="17" ry="21"/>
                    <ellipse cx="502" cy="335" rx="16" ry="19"/>
                    <ellipse cx="523" cy="375" rx="14" ry="16"/>

                    <path d="M380 335 C420 320 465 335 490 370 C510 400 505 440 485 480 C465 520 445 565 425 590 C410 610 375 615 355 600 C330 582 350 540 365 510 C380 480 400 460 390 430 C380 400 350 380 355 360 C360 345 370 338 380 335 Z"/>
                </g>

                <g fill="#286783">
                    <circle cx="450" cy="258" r="3"/>
                    <circle cx="510" cy="260" r="2"/>
                </g>

            </svg>

            <span>Baby Care</span>
        </a>

        <div class="role-pill">
            ${sessionScope.loginUser.admin ? 'ADMINISTRATOR' : 'PARENT'}
        </div>

        <nav class="side-menu">

            <div class="menu-label">OVERVIEW</div>

            <a href="${ctx}/${sessionScope.loginUser.admin ? 'admin' : 'user'}/home" class="${pageContext.request.requestURI.endsWith('/home') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M3 10.5 12 3l9 7.5M5.5 9.5V21h13V9.5M9 21v-7h6v7"/></svg></span> Dashboard</a>

            <c:choose>

                <c:when test="${sessionScope.loginUser.admin}">

                    <div class="menu-label">MANAGEMENT</div>
                    <a href="${ctx}/admin/child" class="${pageContext.request.requestURI.contains('/admin/child') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="7" r="3.5"/><path d="M5 21v-2a7 7 0 0 1 14 0v2M8 12l4 3 4-3"/></svg></span> Child Information</a>
                    <a href="${ctx}/admin/search" class="${pageContext.request.requestURI.contains('/admin/search') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/></svg></span> Search Records</a>
                    <a href="${ctx}/admin/product" class="${pageContext.request.requestURI.contains('/admin/product') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 7h16l-1 14H5L4 7zM8 7V4h8v3M9 11h6"/></svg></span> Food &amp; Product</a>
                    <a href="${ctx}/admin/query" class="${pageContext.request.requestURI.contains('/admin/query') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg></span> Query &amp; Response</a>

                    <div class="menu-label">ACCOUNT</div>
                    <a href="${ctx}/admin/profile" class="${pageContext.request.requestURI.contains('/admin/profile') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></svg></span> Personal Information</a>
                    <a href="${ctx}/admin/change-password.jsp" class="${pageContext.request.requestURI.contains('change-password') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v3"/></svg></span> Change Password</a>
                    <a href="${ctx}/admin/reports" class="${pageContext.request.requestURI.contains('reports') || requestURI.contains('/admin/users') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 20V4h16v16zM8 16v-4M12 16V8M16 16v-6"/></svg></span> Reports</a>

                </c:when>

                <c:otherwise>

                    <div class="menu-label">MY CHILDREN</div>
                    <a href="${ctx}/user/child?action=list" class="${pageContext.request.requestURI.contains('/user/child') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="7" r="3.5"/><path d="M5 21v-2a7 7 0 0 1 14 0v2M8 12l4 3 4-3"/></svg></span> Child Information</a>
                    <a href="${ctx}/user/illness?action=list" class="${pageContext.request.requestURI.contains('illness') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M12 21s-8-5-8-11a4.5 4.5 0 0 1 8-3 4.5 4.5 0 0 1 8 3c0 6-8 11-8 11zM12 8v6M9 11h6"/></svg></span> Illness Record</a>
                    <a href="${ctx}/user/friend?action=list" class="${pageContext.request.requestURI.contains('friend') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3"/><circle cx="17" cy="9" r="2.5"/><path d="M3 20a6 6 0 0 1 12 0M15 16a5 5 0 0 1 6 4"/></svg></span> Friend Details</a>
                    <a href="${ctx}/user/event?action=list" class="${pageContext.request.requestURI.contains('event') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 3v4M17 3v4M3 10h18M8 14h3M8 17h3"/></svg></span> Event Details</a>

                    <div class="menu-label">CATALOGUE</div>
                    <a href="${ctx}/user/product" class="${pageContext.request.requestURI.contains('product') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 7h16l-1 14H5L4 7zM8 7V4h8v3M9 11h6"/></svg></span> Food &amp; Product</a>

                    <div class="menu-label">COMMUNICATION</div>
                    <a href="${ctx}/user/query" class="${pageContext.request.requestURI.contains('query') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 4h16v13H9l-5 4V4zM8 8h8M8 12h6"/></svg></span> Query &amp; Response</a>

                    <div class="menu-label">TOOLS</div>
                    <a href="${ctx}/user/search" class="${pageContext.request.requestURI.contains('search') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/></svg></span> Master Search</a>
                    <a href="${ctx}/user/reports" class="${pageContext.request.requestURI.contains('reports') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><path d="M4 20V4h16v16zM8 16v-4M12 16V8M16 16v-6"/></svg></span> Reports</a>

                    <div class="menu-label">ACCOUNT</div>
                    <a href="${ctx}/user/profile" class="${pageContext.request.requestURI.contains('profile') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></svg></span> Personal Information</a>
                    <a href="${ctx}/user/change-password.jsp" class="${pageContext.request.requestURI.contains('change-password') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="4" y="10" width="16" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v3"/></svg></span> Change Password</a>

                </c:otherwise>

            </c:choose>

            <c:choose>
                <c:when test="${sessionScope.loginUser.admin}">
                    <div class="menu-label">GALLERY MANAGEMENT</div>
                    <a href="${ctx}/admin/public-gallery" class="${pageContext.request.requestURI.contains('/admin/public-gallery') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="m21 15-5-5L5 21"/></svg></span> Public Gallery Management</a>
                </c:when>
                <c:otherwise>
                    <div class="menu-label">MY CHILDREN</div>
                    <a href="${ctx}/user/gallery" class="${pageContext.request.requestURI.contains('/user/gallery') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="m21 15-5-5L5 21"/></svg></span> My Child's Gallery</a>
                </c:otherwise>
            </c:choose>

            <div class="menu-label">WEBSITE</div>
            <a href="${ctx}/root/about.jsp" class="${pageContext.request.requestURI.contains('/root/about.jsp') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7h.01"/></svg></span> About Us</a>
            <a href="${ctx}/root/gallery.jsp" class="${pageContext.request.requestURI.contains('/root/gallery.jsp') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2"/><circle cx="8" cy="8" r="1.5"/><path d="m21 15-5-5L5 21"/></svg></span> Gallery</a>
            <a href="${ctx}/contact" class="${pageContext.request.requestURI.endsWith('/contact') ? 'active' : ''}"><span class="nav-icon"><svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg></span> Contact Us</a>

        </nav>

        <div class="side-account">

            <div class="avatar">
                ${empty sessionScope.loginUser.firstName ? 'BC' : sessionScope.loginUser.firstName.substring(0,1)}
            </div>

            <div class="account-meta">
                <strong><c:out value="${sessionScope.loginUser.fullName}"/></strong>
                <small><c:out value="${sessionScope.loginUser.email}"/></small>
            </div>

            <form method="post" action="${ctx}/logout" style="display:inline"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>"><button class="logout-icon" title="Logout" type="submit"><span>↪</span><span class="logout-label">Logout</span></button></form>

        </div>

    </aside>

    <section class="app-main">

        <header class="app-topbar">

            <button class="mobile-menu" type="button"
                    onclick="document.getElementById('appSidebar').classList.toggle('sidebar-open')">
                ☰
            </button>

            <form class="global-search"
                  action="${ctx}/${sessionScope.loginUser.admin ? 'admin' : 'user'}/search"
                  method="get">

                <span>⌕</span>
                <input type="search" name="q"
                       placeholder="Master search — child, illness, friend, event, product...">

            </form>

            <div class="top-actions">

                <a class="top-icon"
                   href="${ctx}/${sessionScope.loginUser.admin ? 'admin' : 'user'}/reports.jsp"
                   title="Reports">▤</a>

                <a class="new-button"
                   href="${ctx}/${sessionScope.loginUser.admin ? 'admin/child' : 'user/child?action=new'}">
                    ＋ New
                </a>

            </div>

        </header>

        <main class="app-content">

</c:when>

<c:otherwise>

<header class="topbar">

    <!-- SAME ORIGINAL BABY CARE SHIELD LOGO -->
    <div class="brand original-logo">

        <svg class="logo-svg" viewBox="0 0 800 850"
             xmlns="http://www.w3.org/2000/svg">

            <defs>
                <linearGradient id="footBluePublic" x1="0" y1="0" x2="1" y2="1">
                    <stop offset="0%" stop-color="#0876ad"/>
                    <stop offset="100%" stop-color="#248bc0"/>
                </linearGradient>

                <linearGradient id="hexBorderPublic" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0%" stop-color="#ffffff"/>
                    <stop offset="100%" stop-color="#c0c4c6"/>
                </linearGradient>
            </defs>

            <path d="M400 30 L720 220 Q750 240 750 280 L750 610 Q750 650 720 670 L430 800 Q400 815 370 800 L80 670 Q50 650 50 610 L50 280 Q50 240 80 220 Z"
                  fill="url(#hexBorderPublic)"
                  stroke="#d0d0d0"
                  stroke-width="8"/>

            <path d="M400 85 L675 245 Q695 260 695 285 L695 600 Q695 625 675 640 L420 755 Q400 765 380 755 L125 640 Q105 625 105 600 L105 285 Q105 260 125 245 Z"
                  fill="#ffffff"
                  stroke="#999999"
                  stroke-width="10"/>

            <g stroke="#286783" stroke-width="4"
               fill="none" stroke-linecap="round">
                <path d="M220 455 H255 L275 355 L300 520 L325 415 L350 455 H380"/>
                <path d="M220 315 H335 V400"/>
                <path d="M220 550 H335 V605"/>
                <path d="M510 315 H565"/>
                <path d="M505 435 H585"/>
                <path d="M505 490 H565"/>
                <path d="M475 550 H565"/>
                <path d="M510 260 V315"/>
                <path d="M510 490 V605"/>
                <path d="M275 260 V315"/>
                <path d="M275 550 V605"/>
                <path d="M220 375 H250"/>
                <path d="M350 435 H375"/>
                <path d="M540 375 H560"/>
                <path d="M450 590 V605"/>
            </g>

            <g fill="url(#footBluePublic)">
                <ellipse cx="365" cy="285" rx="27" ry="33"/>
                <ellipse cx="425" cy="290" rx="19" ry="25"/>
                <ellipse cx="468" cy="303" rx="17" ry="21"/>
                <ellipse cx="502" cy="335" rx="16" ry="19"/>
                <ellipse cx="523" cy="375" rx="14" ry="16"/>

                <path d="M380 335 C420 320 465 335 490 370 C510 400 505 440 485 480 C465 520 445 565 425 590 C410 610 375 615 355 600 C330 582 350 540 365 510 C380 480 400 460 390 430 C380 400 350 380 355 360 C360 345 370 338 380 335 Z"/>
            </g>

            <g fill="#286783">
                <circle cx="450" cy="258" r="3"/>
                <circle cx="510" cy="260" r="2"/>
            </g>

        </svg>

        <span>Baby Care</span>

    </div>

    <nav class="mainnav">
        <a href="${ctx}/root/index.jsp" class="${param.title eq 'Home' ? 'active' : ''}" ${param.title eq 'Home' ? 'aria-current=page' : ''}>Home</a>
        <a href="${ctx}/root/about.jsp" class="${param.title eq 'About Us' ? 'active' : ''}" ${param.title eq 'About Us' ? 'aria-current=page' : ''}>About Us</a>
        <a href="${ctx}/root/gallery.jsp" class="${param.title eq 'Gallery' ? 'active' : ''}" ${param.title eq 'Gallery' ? 'aria-current=page' : ''}>Gallery</a>
        <a href="${ctx}/contact" class="${param.title eq 'Contact Us' ? 'active' : ''}" ${param.title eq 'Contact Us' ? 'aria-current=page' : ''}>Contact Us</a>
        <a href="${ctx}/root/login.jsp" class="${param.title eq 'Login' ? 'active' : ''}" ${param.title eq 'Login' ? 'aria-current=page' : ''}>Login</a>
        <a href="${ctx}/root/signup.jsp" class="btn-link ${param.title eq 'Sign Up' ? 'active' : ''}" ${param.title eq 'Sign Up' ? 'aria-current=page' : ''}>Sign Up</a>
    </nav>

</header>

<main class="container">

</c:otherwise>

</c:choose>

<c:if test="${not empty error}">
    <div class="alert alert-error"><c:out value="${error}"/></div>
</c:if>

<c:if test="${not empty success}">
    <div class="alert alert-ok"><c:out value="${success}"/></div>
</c:if>

<c:if test="${not empty param.msg}">
    <div class="alert alert-ok"><c:out value="${param.msg}"/></div>
</c:if>

<c:if test="${not empty param.err}">
    <div class="alert alert-error"><c:out value="${param.err}"/></div>
</c:if>
