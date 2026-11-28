
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Admin Dashboard"/>
</jsp:include>

<style>
/* =========================================
   ADMIN DASHBOARD - PREMIUM UI
========================================= */

.admin-dashboard {
    width: 100%;
    color: #25304a;
}

/* WELCOME SECTION */
.admin-welcome {
    position: relative;
    overflow: hidden;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 25px;
    padding: 30px;
    margin-bottom: 25px;
    border-radius: 20px;
    background: linear-gradient(120deg, #243b68, #5269a9);
    color: #fff;
    box-shadow: 0 10px 30px rgba(40, 59, 105, .14);
}

.admin-welcome::after {
    content: "";
    position: absolute;
    width: 230px;
    height: 230px;
    right: 12%;
    top: -130px;
    border-radius: 50%;
    background: rgba(255,255,255,.07);
}

/* Baby banner image: file is stored at Web Pages/assets/baby-care-banner.png */
.admin-welcome.welcome-banner {
    background-image:
        linear-gradient(90deg,
            #087CC2 0%,
            #087CC2 36%,
            rgba(8,124,194,.18) 54%,
            rgba(8,124,194,.72) 72%,
            #087CC2 100%),
        url("${ctx}/assets/baby-care-banner.png");
    background-position: center, 46% center;
    background-size: cover, auto 175%;
    background-repeat: no-repeat;
}
.admin-welcome.welcome-banner::after {
    content: none;
}
@media (max-width: 600px) {
    .admin-welcome.welcome-banner {
        background-size: cover, auto 135%;
        background-position: center, center center;
    }
}

.admin-welcome-content {
    position: relative;
    z-index: 1;
}

.admin-welcome .eyebrow {
    color: #c9d8ff;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 2px;
    margin-bottom: 10px;
}

.admin-welcome h1 {
    font-size: clamp(23px, 3vw, 32px);
    font-weight: 800;
    margin: 0 0 9px;
    color: #fff;
}

.admin-welcome p {
    color: #e0e8fa;
    font-size: 14px;
    margin: 0;
}

.admin-welcome-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    position: relative;
    z-index: 2;
}

.admin-welcome-actions a {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 11px 16px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
    transition: .2s ease;
}

.admin-welcome-actions .report-link {
    color: #fff;
    border: 1px solid rgba(255,255,255,.35);
    background: rgba(255,255,255,.10);
}

.admin-welcome-actions .record-link {
    background: #fff;
    color: #344b7e;
}

.admin-welcome-actions a:hover {
    transform: translateY(-3px);
}

/* STATISTICS */
.admin-section-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin: 27px 0 15px;
}

.admin-section-heading h2 {
    font-size: 17px;
    font-weight: 800;
    margin: 0;
    color: #27334c;
}

.admin-section-heading p {
    font-size: 12px;
    color: #8992a6;
    margin: 4px 0 0;
}

.admin-stats {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 15px;
    margin-bottom: 28px;
}

.admin-stat-card {
    display: flex;
    flex-direction: column;
    min-width: 0;
    padding: 19px;
    border: 1px solid #edf0f5;
    border-radius: 16px;
    background: #fff;
    text-decoration: none;
    color: #26334d;
    box-shadow: 0 4px 16px rgba(32,45,75,.04);
    transition: .25s ease;
}

.admin-stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(32,45,75,.10);
}

.stat-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 18px;
}

.stat-icon {
    width: 42px;
    height: 42px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 21px;
    font-weight: 700;
}

.stat-coral .stat-icon { background:#fff0ed; color:#e47c70; }
.stat-mint .stat-icon { background:#e8f8f1; color:#37ae83; }
.stat-peri .stat-icon { background:#efedff; color:#8276d9; }
.stat-blue .stat-icon { background:#e9f3ff; color:#5597dc; }
.stat-amber .stat-icon { background:#fff5df; color:#d99a32; }

.stat-tag {
    font-size: 10px;
    font-weight: 700;
    color: #9ba4b5;
}

.admin-stat-card strong {
    font-size: 29px;
    font-weight: 800;
    line-height: 1.2;
    margin-bottom: 7px;
    color: #26334d;
}

.stat-label {
    font-size: 10px;
    font-weight: 800;
    letter-spacing: .7px;
    color: #68748a;
}

.stat-description {
    margin-top: 6px;
    color: #a0a8b7;
    font-size: 11px;
}

/* MAIN DASHBOARD GRID */
.admin-content-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.65fr) minmax(260px, .85fr);
    gap: 20px;
    align-items: start;
}

.admin-panel {
    background: #fff;
    border: 1px solid #edf0f5;
    border-radius: 17px;
    padding: 22px;
    box-shadow: 0 4px 18px rgba(32,45,75,.04);
}

.admin-panel-heading {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 20px;
}

.admin-panel-icon {
    width: 42px;
    height: 42px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: #edf2ff;
    color: #536da9;
    font-size: 20px;
}

.admin-panel-heading h2 {
    font-size: 16px;
    font-weight: 800;
    margin: 0 0 4px;
    color: #27334c;
}

.admin-panel-heading p {
    font-size: 11px;
    color: #98a1b1;
    margin: 0;
}

/* MODULE CARDS */
.admin-module-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0,1fr));
    gap: 12px;
}

.admin-module-card {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 15px;
    border: 1px solid #edf0f5;
    border-radius: 13px;
    text-decoration: none;
    background: #fff;
    transition: .22s ease;
}

.admin-module-card:hover {
    border-color: #cbd6f3;
    background: #f8faff;
    transform: translateY(-3px);
    box-shadow: 0 7px 16px rgba(45,65,110,.06);
}

.module-icon {
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 39px;
    height: 39px;
    border-radius: 11px;
    font-size: 19px;
}

.module-blue { background:#eaf1ff; color:#5275c5; }
.module-green { background:#e9f8f0; color:#35a67b; }
.module-purple { background:#f1edff; color:#8874d5; }
.module-orange { background:#fff1e7; color:#df8d52; }
.module-pink { background:#fff0f4; color:#d97c9a; }
.module-cyan { background:#e9f7fb; color:#43a2ba; }

.module-text {
    min-width: 0;
}

.module-text b {
    display: block;
    color: #34405a;
    font-size: 12px;
    margin: 2px 0 6px;
}

.module-text small {
    display: block;
    color: #9aa3b3;
    font-size: 10px;
    line-height: 1.5;
}

/* QUICK ACTIONS */
.admin-quick-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
}

.admin-quick-link {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border: 1px solid #edf0f5;
    border-radius: 12px;
    text-decoration: none;
    color: #45516a;
    transition: .2s ease;
}

.admin-quick-link:hover {
    background: #f8faff;
    border-color: #d9e2f7;
    transform: translateX(3px);
}

.quick-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 35px;
    height: 35px;
    border-radius: 10px;
    font-size: 17px;
    font-weight: 800;
}

.quick-icon.amber { background:#fff4df; color:#d69a36; }
.quick-icon.mint { background:#e8f8f0; color:#37aa7e; }
.quick-icon.peri { background:#efedff; color:#8276d9; }
.quick-icon.coral { background:#fff0ed; color:#df8175; }

.quick-link-text {
    flex: 1;
    font-size: 12px;
    font-weight: 700;
}

.quick-arrow {
    color: #a5adbb;
    font-size: 18px;
}

/* RESPONSIVE */
@media (max-width: 1100px) {
    .admin-stats {
        grid-template-columns: repeat(3, minmax(0,1fr));
    }
}

@media (max-width: 850px) {
    .admin-content-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 600px) {
    .admin-welcome {
        flex-direction: column;
        align-items: flex-start;
        padding: 23px 19px;
    }

    .admin-welcome-actions {
        width: 100%;
    }

    .admin-welcome-actions a {
        flex: 1;
    }

    .admin-stats {
        grid-template-columns: repeat(2, minmax(0,1fr));
        gap: 10px;
    }

    .admin-stat-card {
        padding: 14px;
    }

    .admin-stat-card strong {
        font-size: 25px;
    }

    .stat-icon {
        width: 36px;
        height: 36px;
    }

    .admin-panel {
        padding: 16px;
    }

    .admin-module-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 360px) {
    .admin-stats {
        grid-template-columns: 1fr;
    }
}

/* Reference-matched outline icon system */
.dash-icon {
    width: 1em;
    height: 1em;
    display: block;
    fill: none;
    stroke: currentColor;
    stroke-width: 2;
    stroke-linecap: round;
    stroke-linejoin: round;
}
.stat-icon, .module-icon, .quick-icon, .admin-panel-icon {
    background: transparent !important;
    color: #257DB5 !important;
    border: 0 !important;
    border-radius: 0 !important;
    box-shadow: none !important;
}
.stat-icon { width: 42px; height: 42px; font-size: 37px; }
.module-icon { width: 34px; height: 34px; font-size: 25px; }
.quick-icon { width: 30px; height: 30px; font-size: 23px; }
.admin-panel-icon { width: 42px; height: 42px; font-size: 34px; }
.stat-coral .stat-icon,
.stat-mint .stat-icon,
.stat-peri .stat-icon,
.stat-blue .stat-icon,
.stat-amber .stat-icon,
.module-blue, .module-green, .module-purple, .module-orange, .module-pink, .module-cyan,
.quick-icon.amber, .quick-icon.mint, .quick-icon.peri, .quick-icon.coral {
    background: transparent !important;
    color: #257DB5 !important;
}

</style>

<div class="admin-dashboard">

    <!-- WELCOME SECTION -->
    <section class="admin-welcome welcome-banner">
        <div class="admin-welcome-content">
            <p class="eyebrow">BABY CARE · ADMINISTRATION</p>

            <h1>
                Welcome back,
                <c:out value="${sessionScope.loginUser.firstName}"/>!
            </h1>

            <p>Manage users, child records and Baby Care services from one place.</p>
        </div>

        <div class="admin-welcome-actions">
            <a class="report-link" href="${ctx}/admin/reports.jsp">
                ▤ &nbsp; Reports
            </a>

            <a class="record-link" href="${ctx}/admin/child">
                ⌕ &nbsp; View records
            </a>
        </div>
    </section>

    <!-- STATISTICS HEADING -->
    <div class="admin-section-heading">
        <div>
            <h2>Dashboard Overview</h2>
            <p>Current application statistics</p>
        </div>
    </div>

    <!-- STATISTICS CARDS -->
    <section class="admin-stats">

        <a class="admin-stat-card stat-coral" href="${ctx}/admin/users">
            <div class="stat-top">
                <span class="stat-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M16 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="10" cy="7" r="4"/><path d="M20 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg></span>
                <span class="stat-tag">USERS</span>
            </div>

            <strong><c:out value="${totalUsers}" default="0"/></strong>
            <span class="stat-label">REGISTERED USERS</span>
            <small class="stat-description">Parent accounts</small>
        </a>

        <a class="admin-stat-card stat-mint" href="${ctx}/admin/child">
            <div class="stat-top">
                <span class="stat-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8l1.1 1.1L12 21l7.8-7.5 1.1-1.1a5.5 5.5 0 0 0-.1-7.8Z"/></svg></span>
                <span class="stat-tag">CHILDREN</span>
            </div>

            <strong><c:out value="${totalChildren}" default="0"/></strong>
            <span class="stat-label">CHILD RECORDS</span>
            <small class="stat-description">All child profiles</small>
        </a>

        <a class="admin-stat-card stat-peri" href="${ctx}/admin/product">
            <div class="stat-top">
                <span class="stat-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m12 2 9 5-9 5-9-5 9-5Z"/><path d="m3 12 9 5 9-5M3 17l9 5 9-5"/></svg></span>
                <span class="stat-tag">CATALOGUE</span>
            </div>

            <strong><c:out value="${totalProducts}" default="0"/></strong>
            <span class="stat-label">FOOD &amp; PRODUCTS</span>
            <small class="stat-description">Catalogue items</small>
        </a>

        <a class="admin-stat-card stat-blue" href="${ctx}/admin/query">
            <div class="stat-top">
                <span class="stat-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M21 15a4 4 0 0 1-4 4H7l-4 3V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4z"/><path d="M8 9h8M8 13h8"/></svg></span>
                <span class="stat-tag">MESSAGES</span>
            </div>

            <strong><c:out value="${totalQueries}" default="0"/></strong>
            <span class="stat-label">TOTAL QUERIES</span>
            <small class="stat-description">Parent messages</small>
        </a>

        <a class="admin-stat-card stat-amber" href="${ctx}/admin/query">
            <div class="stat-top">
                <span class="stat-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 8v5M12 16h.01"/></svg></span>
                <span class="stat-tag">ACTION</span>
            </div>

            <strong><c:out value="${pendingQueries}" default="0"/></strong>
            <span class="stat-label">PENDING QUERIES</span>
            <small class="stat-description">Need a response</small>
        </a>

    </section>

    <!-- MAIN CONTENT -->
    <section class="admin-content-grid">

        <!-- ADMINISTRATION MODULES -->
        <div class="admin-panel">

            <div class="admin-panel-heading">
                <span class="admin-panel-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8Z"/><path d="m19.4 15 .1.1 1.4 1.1-1.4 2.4-1.7-.6a8 8 0 0 1-1.5.9l-.3 1.8h-2.8l-.3-1.8a8 8 0 0 1-1.5-.9l-1.7.6-1.4-2.4 1.4-1.1a7 7 0 0 1 0-1.8l-1.4-1.1 1.4-2.4 1.7.6a8 8 0 0 1 1.5-.9l.3-1.8h2.8l.3 1.8a8 8 0 0 1 1.5.9l1.7-.6 1.4 2.4-1.4 1.1a7 7 0 0 1 0 1.8Z"/></svg></span>

                <div>
                    <h2>Administration</h2>
                    <p>Manage the core application modules</p>
                </div>
            </div>

            <div class="admin-module-grid">

                <a class="admin-module-card" href="${ctx}/admin/child">
                    <span class="module-icon module-blue"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="6" r="3"/><path d="M6 21v-2a6 6 0 0 1 12 0v2M9 13l-2 3m8-3 2 3"/></svg></span>
                    <span class="module-text">
                        <b>Child Information</b>
                        <small>View and manage all child records</small>
                    </span>
                </a>

                <a class="admin-module-card" href="${ctx}/admin/search">
                    <span class="module-icon module-purple"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-4-4"/></svg></span>
                    <span class="module-text">
                        <b>Search Records</b>
                        <small>Find child and user records</small>
                    </span>
                </a>

                <a class="admin-module-card" href="${ctx}/admin/product">
                    <span class="module-icon module-green"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m12 3 9 5-9 5-9-5 9-5Z"/><path d="M3 8v8l9 5 9-5V8"/></svg></span>
                    <span class="module-text">
                        <b>Food &amp; Product</b>
                        <small>Add, update and remove products</small>
                    </span>
                </a>

                <a class="admin-module-card" href="${ctx}/admin/query">
                    <span class="module-icon module-orange"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M21 15a4 4 0 0 1-4 4H7l-4 3V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4z"/><path d="M8 9h8M8 13h8"/></svg></span>
                    <span class="module-text">
                        <b>Query &amp; Response</b>
                        <small>Respond to parent questions</small>
                    </span>
                </a>

                <a class="admin-module-card" href="${ctx}/admin/profile">
                    <span class="module-icon module-pink"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></svg></span>
                    <span class="module-text">
                        <b>Personal Information</b>
                        <small>Manage your admin profile</small>
                    </span>
                </a>

                <a class="admin-module-card" href="${ctx}/admin/reports.jsp">
                    <span class="module-icon module-cyan"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V4h16v16H4Z"/><path d="M8 16v-4m4 4V8m4 8v-6"/></svg></span>
                    <span class="module-text">
                        <b>Reports</b>
                        <small>View and print reports</small>
                    </span>
                </a>

            </div>
        </div>

        <!-- QUICK ACTIONS -->
        <div class="admin-panel">

            <div class="admin-panel-heading">
                <span class="admin-panel-icon"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m13 2-3 9h7L9 22l2-9H4l9-11Z"/></svg></span>

                <div>
                    <h2>Quick Actions</h2>
                    <p>Common administrator actions</p>
                </div>
            </div>

            <div class="admin-quick-list">

                <a class="admin-quick-link" href="${ctx}/admin/query">
                    <span class="quick-icon amber"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 8v5M12 16h.01"/></svg></span>
                    <span class="quick-link-text">Pending queries</span>
                    <span class="quick-arrow">›</span>
                </a>

                <a class="admin-quick-link" href="${ctx}/admin/product">
                    <span class="quick-icon mint"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg></span>
                    <span class="quick-link-text">Manage products</span>
                    <span class="quick-arrow">›</span>
                </a>

                <a class="admin-quick-link" href="${ctx}/admin/search">
                    <span class="quick-icon peri"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-4-4"/></svg></span>
                    <span class="quick-link-text">Search records</span>
                    <span class="quick-arrow">›</span>
                </a>

                <a class="admin-quick-link" href="${ctx}/admin/profile">
                    <span class="quick-icon coral"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/></svg></span>
                    <span class="quick-link-text">My profile</span>
                    <span class="quick-arrow">›</span>
                </a>

                <a class="admin-quick-link" href="${ctx}/admin/reports.jsp">
                    <span class="quick-icon peri"><svg class="dash-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V4h16v16H4Z"/><path d="M8 16v-4m4 4V8m4 8v-6"/></svg></span>
                    <span class="quick-link-text">View reports</span>
                    <span class="quick-arrow">›</span>
                </a>

            </div>
        </div>

    </section>

</div>

<jsp:include page="/includes/footer.jsp"/>
