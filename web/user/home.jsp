
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Parent Dashboard"/>
</jsp:include>

<style>
/* Baby Care User Dashboard - Simple Responsive Design */

.uc-dashboard {
    width: 100%;
    box-sizing: border-box;
}

.uc-dashboard * {
    box-sizing: border-box;
}

/* Dashboard heading */
.uc-dashboard .page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 22px;
}

.uc-dashboard .page-heading h1 {
    margin-bottom: 6px;
}

.uc-dashboard .heading-actions {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}

/* Statistics cards */
.uc-dashboard .metric-grid {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 12px;
    margin-bottom: 18px;
}

.uc-dashboard .metric-card {
    min-width: 0;
    transition: transform 0.2s ease;
}

.uc-dashboard .metric-card:hover {
    transform: translateY(-3px);
}

/* Main dashboard panels */
.uc-dashboard .dashboard-grid {
    display: grid;
    grid-template-columns: 1fr 1.2fr;
    gap: 14px;
}

.uc-dashboard .dash-panel {
    min-width: 0;
    padding: 17px;
}

.uc-dashboard .wide-panel {
    grid-column: 1 / -1;
}

.uc-dashboard .panel-title {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    margin-bottom: 16px;
}

.uc-dashboard .panel-title h2 {
    margin: 0 0 5px;
}

.uc-dashboard .panel-title p {
    margin: 0;
}

/* Category list */
.uc-dashboard .category-list {
    display: flex;
    flex-direction: column;
    gap: 3px;
}

.uc-dashboard .category-list a {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 6px;
    border-radius: 7px;
    text-decoration: none;
    transition: background 0.2s ease;
}

.uc-dashboard .category-list a:hover {
    background: rgba(255,255,255,0.05);
}

.uc-dashboard .category-list a b {
    margin-left: auto;
}

/* Quick actions */
.uc-dashboard .quick-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 9px;
}

.uc-dashboard .quick-grid a {
    min-height: 76px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    gap: 8px;
    text-align: center;
    border-radius: 9px;
    text-decoration: none;
    transition: transform 0.2s ease;
}

.uc-dashboard .quick-grid a:hover {
    transform: translateY(-2px);
}

/* Baby Care tools */
.uc-dashboard .module-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 10px;
}

.uc-dashboard .module-tile {
    min-width: 0;
    transition: transform 0.2s ease;
}

.uc-dashboard .module-tile:hover {
    transform: translateY(-2px);
}

/* Tablet */
@media (max-width: 1100px) {
    .uc-dashboard .metric-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr));
    }

    .uc-dashboard .dashboard-grid {
        grid-template-columns: 1fr 1fr;
    }
}

/* Mobile */
@media (max-width: 700px) {
    .uc-dashboard .page-heading {
        align-items: flex-start;
    }

    .uc-dashboard .metric-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .uc-dashboard .dashboard-grid {
        grid-template-columns: 1fr;
    }

    .uc-dashboard .wide-panel {
        grid-column: auto;
    }

    .uc-dashboard .quick-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .uc-dashboard .module-grid {
        grid-template-columns: 1fr;
    }
}

/* Small mobile screens */
@media (max-width: 380px) {
    .uc-dashboard .metric-grid {
        grid-template-columns: 1fr;
    }

    .uc-dashboard .heading-actions {
        width: 100%;
    }
}

/* Consistent blue SVG outline icons across the parent dashboard */
.uc-dashboard .uc-svg-icon {
    width: 21px;
    height: 21px;
    min-width: 21px;
    display: inline-block;
    vertical-align: middle;
    fill: none;
    stroke: #257DB5;
    stroke-width: 1.8;
    stroke-linecap: round;
    stroke-linejoin: round;
}
.uc-dashboard .metric-icon .uc-svg-icon { width: 22px; height: 22px; }
.uc-dashboard .panel-title > .uc-svg-icon { width: 20px; height: 20px; margin-top: 1px; }
.uc-dashboard .module-tile > .uc-svg-icon { width: 19px; height: 19px; }
.uc-dashboard .quick-grid .uc-svg-icon { width: 19px; height: 19px; }
.uc-dashboard .quick-grid b { display: inline-flex; align-items: center; justify-content: center; }
.uc-dashboard .btn-secondary .uc-svg-icon { width: 16px; height: 16px; }


/* ===== Premium dashboard refinements ===== */
.uc-dashboard{max-width:1600px;margin:0 auto;padding:8px 4px 22px}
.uc-dashboard .page-heading{padding:8px 2px 18px;align-items:center}
.uc-dashboard .page-heading h1{font-size:clamp(25px,2.2vw,32px);letter-spacing:-.5px;color:#12365d;margin-top:2px}
.uc-dashboard .page-heading .eyebrow{letter-spacing:2px;font-size:10px;font-weight:800;color:#1685c5;margin:0 0 8px}
.uc-dashboard .page-subtitle{font-size:14px;color:#71839a;margin:7px 0 0}
.uc-dashboard .heading-actions{gap:10px}
.uc-dashboard .metric-grid{gap:15px;margin-bottom:20px}
.uc-dashboard .metric-card{position:relative;overflow:hidden;border:1px solid #e2ebf5;border-radius:16px;padding:20px 18px;min-height:142px;background:#fff;box-shadow:0 5px 18px rgba(23,54,93,.045);text-decoration:none}
.uc-dashboard .metric-card:after{content:"";position:absolute;left:0;top:0;height:3px;width:100%;background:linear-gradient(90deg,#1685c5,#55b7df);opacity:.7}
.uc-dashboard .metric-card:hover{box-shadow:0 10px 24px rgba(23,54,93,.09);border-color:#c9dff1}
.uc-dashboard .metric-icon{display:flex;align-items:center;justify-content:center;width:38px;height:38px;border-radius:12px;background:#eef7ff;margin-bottom:12px}
.uc-dashboard .metric-card strong{font-size:27px;line-height:1.15;color:#163b65;font-weight:800}
.uc-dashboard .metric-label{font-size:10px;letter-spacing:.65px;font-weight:800;color:#25486c;margin-top:6px}
.uc-dashboard .metric-card small{font-size:12px;color:#8294a9;margin-top:5px}
.uc-dashboard .dashboard-grid{gap:18px;grid-template-columns:minmax(0,.95fr) minmax(0,1.15fr)}
.uc-dashboard .dash-panel{background:#fff;border:1px solid #e2ebf5;border-radius:17px;padding:22px;box-shadow:0 5px 18px rgba(23,54,93,.045)}
.uc-dashboard .panel-title{align-items:center;gap:12px;margin-bottom:20px}
.uc-dashboard .panel-title h2{font-size:16px;color:#173b63;font-weight:800}
.uc-dashboard .panel-title p{font-size:12px;color:#8193a8;margin-top:5px}
.uc-dashboard .panel-title>.uc-svg-icon{background:#eef7ff;padding:9px;box-sizing:content-box;border-radius:12px}
.uc-dashboard .category-list{gap:5px}
.uc-dashboard .category-list a{padding:12px 10px;border-radius:10px;color:#46617d;font-size:13px}
.uc-dashboard .category-list a:hover{background:#f3f8fc}
.uc-dashboard .category-list a b{color:#163b65;font-size:13px}
.uc-dashboard .quick-grid{gap:12px}
.uc-dashboard .quick-grid a{min-height:92px;border:1px solid #e2ebf5;border-radius:13px;background:#fbfdff;padding:14px 10px;color:#375879;font-size:12px}
.uc-dashboard .quick-grid a:hover{background:#f2f8fd;border-color:#c7e1f3;box-shadow:0 5px 15px rgba(23,54,93,.05)}
.uc-dashboard .quick-grid b{width:35px;height:35px;border-radius:11px;background:#eef7ff}
.uc-dashboard .quick-grid b .uc-svg-icon{stroke:#1786c4}
.uc-dashboard .wide-panel{margin-top:0}
.uc-dashboard .module-grid{gap:13px}
.uc-dashboard .module-tile{display:grid;grid-template-columns:38px 1fr;grid-template-rows:auto auto;column-gap:12px;align-items:center;padding:16px;border:1px solid #e2ebf5;border-radius:13px;background:#fff;text-decoration:none}
.uc-dashboard .module-tile:hover{border-color:#c7e1f3;background:#fbfdff;box-shadow:0 5px 15px rgba(23,54,93,.05)}
.uc-dashboard .module-tile>span{grid-row:1/3;width:38px;height:38px;display:flex;align-items:center;justify-content:center;border-radius:11px;background:#eef7ff}
.uc-dashboard .module-tile>b{color:#20466c;font-size:13px;font-weight:800}
.uc-dashboard .module-tile>small{color:#8294a9;font-size:11px;line-height:1.5;margin-top:4px}
.uc-dashboard .uc-svg-icon{stroke:#1786c4}
@media(max-width:1100px){
 .uc-dashboard .dashboard-grid{grid-template-columns:1fr 1fr}
 .uc-dashboard .metric-grid{grid-template-columns:repeat(3,minmax(0,1fr))}
}
@media(max-width:700px){
 .uc-dashboard{padding:0 0 15px}
 .uc-dashboard .page-heading{padding:6px 0 16px}
 .uc-dashboard .metric-grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:10px}
 .uc-dashboard .metric-card{padding:15px;min-height:130px}
 .uc-dashboard .dashboard-grid{grid-template-columns:1fr;gap:13px}
 .uc-dashboard .dash-panel{padding:17px}
 .uc-dashboard .module-grid{grid-template-columns:1fr}
}
@media(max-width:380px){
 .uc-dashboard .metric-grid{grid-template-columns:1fr}
}

</style>

<div class="uc-dashboard">

    <!-- Welcome Section -->
    <section class="page-heading">
        <div>
            <p class="eyebrow">YOUR FAMILY WORKSPACE</p>

            <h1>
                Welcome back,
                <c:out value="${sessionScope.loginUser.firstName}"/>
            </h1>

            <p class="page-subtitle">
                Everything about your little ones, in one place.
            </p>
        </div>

        <div class="heading-actions">
            <a class="btn-secondary" href="${ctx}/user/reports.jsp">
                <svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="3" width="18" height="18" rx="2"/><path d="M8 16v-4m4 4V8m4 8v-6"/></svg> &nbsp; Reports
            </a>

            <a class="new-button" href="${ctx}/user/child?action=new">
                ＋ Add child
            </a>
        </div>
    </section>

    <!-- Statistics Cards -->
    <section class="metric-grid">

        <a class="metric-card metric-coral"
           href="${ctx}/user/child?action=list">

            <span class="metric-icon"><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="6.5" r="3"/><path d="M5 21v-2a7 7 0 0 1 14 0v2M9 13l3 2 3-2"/></svg></span>

            <strong>
                <c:out value="${totalChildren}" default="0"/>
            </strong>

            <span class="metric-label">MY CHILDREN</span>
            <small>Child profiles</small>
        </a>

        <a class="metric-card metric-mint"
           href="${ctx}/user/illness?action=list">

            <span class="metric-icon"><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8L12 21l8-7.6 1-1a5.5 5.5 0 0 0-.2-7.8Z"/></svg></span>

            <strong>
                <c:out value="${totalIllness}" default="0"/>
            </strong>

            <span class="metric-label">ILLNESS ENTRIES</span>
            <small>Health history</small>
        </a>

        <a class="metric-card metric-peri"
           href="${ctx}/user/friend?action=list">

            <span class="metric-icon"><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="7" r="3"/><circle cx="17" cy="8" r="2"/><path d="M3 21v-2a6 6 0 0 1 12 0v2M15 15a5 5 0 0 1 6 5v1"/></svg></span>

            <strong>
                <c:out value="${totalFriends}" default="0"/>
            </strong>

            <span class="metric-label">FRIENDS LOGGED</span>
            <small>Playmates &amp; contacts</small>
        </a>

        <a class="metric-card metric-amber"
           href="${ctx}/user/event?action=list">

            <span class="metric-icon"><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18M8 14h3m-3 3h7"/></svg></span>

            <strong>
                <c:out value="${totalEvents}" default="0"/>
            </strong>

            <span class="metric-label">EVENTS RECORDED</span>
            <small>Celebrations &amp; milestones</small>
        </a>

        <a class="metric-card metric-info"
           href="${ctx}/user/query">

            <span class="metric-icon"><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M21 11.5a8.5 8.5 0 0 1-8.5 8.5H5l-3 2v-10.5A8.5 8.5 0 1 1 21 11.5Z"/><path d="M8 11h8M8 15h5"/></svg></span>

            <strong>
                <c:out value="${totalQueries}" default="0"/>
            </strong>

            <span class="metric-label">OPEN QUERIES</span>
            <small>Messages to support</small>
        </a>

    </section>

    <!-- Main Dashboard -->
    <section class="dashboard-grid">

        <!-- Records by Category -->
        <div class="dash-panel category-panel">

            <div class="panel-title">
                <svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m12 3 9 9-9 9-9-9 9-9Z"/><path d="M12 8v8"/></svg>

                <div>
                    <h2>Records by category</h2>
                    <p>Quick access across your Baby Care workspace</p>
                </div>
            </div>

            <div class="category-list">

                <a href="${ctx}/user/child?action=list">
                    <i class="dot dot-coral"></i>
                    <span>Children</span>
                    <b><c:out value="${totalChildren}" default="0"/></b>
                </a>

                <a href="${ctx}/user/illness?action=list">
                    <i class="dot dot-mint"></i>
                    <span>Illness</span>
                    <b><c:out value="${totalIllness}" default="0"/></b>
                </a>

                <a href="${ctx}/user/friend?action=list">
                    <i class="dot dot-peri"></i>
                    <span>Friends</span>
                    <b><c:out value="${totalFriends}" default="0"/></b>
                </a>

                <a href="${ctx}/user/event?action=list">
                    <i class="dot dot-amber"></i>
                    <span>Events</span>
                    <b><c:out value="${totalEvents}" default="0"/></b>
                </a>

                <a href="${ctx}/user/query">
                    <i class="dot dot-info"></i>
                    <span>Queries</span>
                    <b><c:out value="${totalQueries}" default="0"/></b>
                </a>

                <a href="${ctx}/user/product">
                    <i class="dot dot-rose"></i>
                    <span>Products</span>
                    <b>Catalogue</b>
                </a>

            </div>
        </div>

        <!-- Quick Actions -->
        <div class="dash-panel quick-panel">

            <div class="panel-title">
                <svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m12 2 1.8 7.2L21 12l-7.2 2.8L12 22l-1.8-7.2L3 12l7.2-2.8L12 2Z"/></svg>

                <div>
                    <h2>Quick actions</h2>
                    <p>Common tasks, one click away</p>
                </div>
            </div>

            <div class="quick-grid">

                <a href="${ctx}/user/child?action=new">
                    <b class="quick-coral"><svg class="uc-svg-icon uc-plus-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg></b>
                    <span>Add child</span>
                </a>

                <a href="${ctx}/user/illness?action=new">
                    <b class="quick-mint"><svg class="uc-svg-icon uc-plus-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg></b>
                    <span>Illness record</span>
                </a>

                <a href="${ctx}/user/friend?action=new">
                    <b class="quick-peri"><svg class="uc-svg-icon uc-plus-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg></b>
                    <span>Add friend</span>
                </a>

                <a href="${ctx}/user/event?action=new">
                    <b class="quick-amber"><svg class="uc-svg-icon uc-plus-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg></b>
                    <span>Add event</span>
                </a>

            </div>
        </div>

        <!-- Baby Care Tools -->
        <div class="dash-panel wide-panel">

            <div class="panel-title">
                <svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8L12 21l8-7.6 1-1a5.5 5.5 0 0 0-.2-7.8Z"/></svg>

                <div>
                    <h2>Your Baby Care tools</h2>
                    <p>Manage important details for your child and family</p>
                </div>
            </div>

            <div class="module-grid">

                <a class="module-tile"
                   href="${ctx}/user/child?action=list">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="6.5" r="3"/><path d="M5 21v-2a7 7 0 0 1 14 0v2M9 13l3 2 3-2"/></svg></span>
                    <b>Child Information</b>
                    <small>Add, view, update or remove child details</small>
                </a>

                <a class="module-tile"
                   href="${ctx}/user/illness?action=list">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8L12 21l8-7.6 1-1a5.5 5.5 0 0 0-.2-7.8Z"/></svg></span>
                    <b>Illness Record</b>
                    <small>Maintain health and treatment history</small>
                </a>

                <a class="module-tile"
                   href="${ctx}/user/friend?action=list">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="7" r="3"/><circle cx="17" cy="8" r="2"/><path d="M3 21v-2a6 6 0 0 1 12 0v2M15 15a5 5 0 0 1 6 5v1"/></svg></span>
                    <b>Friend Details</b>
                    <small>Keep playmate and contact information</small>
                </a>

                <a class="module-tile"
                   href="${ctx}/user/event?action=list">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18M8 14h3m-3 3h7"/></svg></span>
                    <b>Event Details</b>
                    <small>Record birthdays and celebrations</small>
                </a>

                <a class="module-tile"
                   href="${ctx}/user/product">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 8h18l-1.5 13h-15L3 8Z"/><path d="M8 8V6a4 4 0 0 1 8 0v2"/></svg></span>
                    <b>Food &amp; Product</b>
                    <small>Explore the baby care catalogue</small>
                </a>

                <a class="module-tile"
                   href="${ctx}/user/query">

                    <span><svg class="uc-svg-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M21 11.5a8.5 8.5 0 0 1-8.5 8.5H5l-3 2v-10.5A8.5 8.5 0 1 1 21 11.5Z"/><path d="M8 11h8M8 15h5"/></svg></span>
                    <b>Query &amp; Response</b>
                    <small>Ask the administrator for help</small>
                </a>

            </div>
        </div>

    </section>

</div>

<jsp:include page="/includes/footer.jsp"/>
