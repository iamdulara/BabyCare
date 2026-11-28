
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Query & Response"/>
</jsp:include>

<div class="sidenav">
    <jsp:include page="/includes/user-nav.jsp"/>
</div>

<section class="card query-page">

    <div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap">
        <div>
            <div class="query-title-row"><span class="query-brand-icon" aria-hidden="true"><svg viewBox="0 0 48 48" width="30" height="30"><path d="M24 3 40 12V31L24 43 8 31V12Z" fill="#fff" stroke="#9bbbd4" stroke-width="2"/><path d="M18 24h12M24 18v12" stroke="#1682b8" stroke-width="2.5" stroke-linecap="round"/><circle cx="24" cy="24" r="7" fill="none" stroke="#1682b8" stroke-width="2"/></svg></span><h2>Query &amp; Response</h2></div>
            <p class="hint">Baby Care Management System</p>
        </div>
    </div>

    <c:if test="${not empty param.msg}">
        <div class="alert alert-success">
            <c:out value="${param.msg}"/>
        </div>
    </c:if>

    <c:if test="${not empty param.err}">
        <div class="alert alert-danger">
            <c:out value="${param.err}"/>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <div class="query-columns"><div class="query-send-panel"><h3>Send a Query to Administrator</h3>

    <form method="post"
          action="${pageContext.request.contextPath}/user/query"
          enctype="multipart/form-data"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

        <label>Email</label>
        <input type="email"
               name="email"
               required
               maxlength="100"
               value="<c:out value='${draft.email}'/>">

        <label>Contact</label>
        <input type="tel"
               name="contact"
               required
               maxlength="10"
               value="<c:out value='${draft.contact}'/>">

        <label>Subject</label>
        <input type="text"
               name="subject"
               required
               maxlength="100"
               value="<c:out value='${draft.subject}'/>">

        <label>Message</label>
        <textarea name="message"
                  required
                  maxlength="500"><c:out value="${draft.message}"/></textarea>

        <label>Attachment (Optional)</label>

        <input type="file"
               name="attachment"
               accept=".jpg,.jpeg,.png,.gif,.pdf">

        <p class="hint">
            Allowed files: JPG, JPEG, PNG, GIF and PDF.
            Maximum size: 3 MB.
        </p>

        <button type="submit" class="btn">
            Submit Query
        </button>

    </form>

</div><div class="query-history-panel"><h3>Your Queries</h3>
    <div class="user-query-tools"><input id="uqSearch" type="search" placeholder="Search by subject or message..."/><select id="uqStatus"><option value="all">All Status</option><option value="pending">Pending</option><option value="answered">Responded</option></select><button type="button" class="btn" onclick="location.reload()" title="Refresh">↻</button></div>
    <div class="uq-card-list" style="margin-top:18px">
        <c:forEach items="${queries}" var="q">
            <article class="uq-row uq-card" data-status="${empty q.response ? 'pending' : 'answered'}" data-search="${fn:toLowerCase(q.subject)} ${fn:toLowerCase(q.message)}">
                <div class="uq-card-head"><div class="uq-card-title"><h4><c:out value="${q.subject}"/></h4><span class="uq-date"><c:out value="${q.queryDate}"/></span></div><c:choose><c:when test="${not empty q.response}"><span class="uq-answered">✓ Responded</span></c:when><c:otherwise><span class="uq-pending">◷ Pending</span></c:otherwise></c:choose></div>
                <div class="uq-card-content"><div class="uq-message-panel"><strong>Your Message</strong><p><c:out value="${q.message}"/></p>
                    <c:if test="${not empty q.attachment}"><c:url var="attachmentUrl" value="/attachment/${q.queryId}"/><div class="uq-attachment"><c:choose><c:when test="${fn:endsWith(fn:toLowerCase(q.attachment), '.jpg') or fn:endsWith(fn:toLowerCase(q.attachment), '.jpeg') or fn:endsWith(fn:toLowerCase(q.attachment), '.png') or fn:endsWith(fn:toLowerCase(q.attachment), '.gif')}"><a href="${attachmentUrl}" target="_blank" rel="noopener noreferrer"><img src="${attachmentUrl}" alt="Query attachment"/></a><a href="${attachmentUrl}" target="_blank" rel="noopener noreferrer">View Image</a></c:when><c:when test="${fn:endsWith(fn:toLowerCase(q.attachment), '.pdf')}"><a href="${attachmentUrl}" target="_blank" rel="noopener noreferrer">View PDF</a></c:when><c:otherwise><a href="${attachmentUrl}" target="_blank" rel="noopener noreferrer">View Attachment</a></c:otherwise></c:choose></div></c:if>
                </div><div class="uq-admin-panel"><strong>Administrator Response</strong><c:choose><c:when test="${not empty q.response}"><p><c:out value="${q.response}"/></p></c:when><c:otherwise><p class="hint">Not responded yet. We will get back to you soon.</p></c:otherwise></c:choose></div></div>
            </article>
        </c:forEach>
    </div>
</div>
<style id="uq-card-layout">
.query-history-panel{min-width:0!important;width:100%!important}.query-history-panel .user-query-tools{display:grid!important;grid-template-columns:minmax(0,1fr) minmax(130px,220px) auto!important;align-items:center!important}.uq-card-list{display:grid;gap:16px}.uq-card{display:block!important;background:#fff;border:1px solid #dce8f5;border-radius:14px;padding:16px!important;box-shadow:0 2px 8px rgba(20,70,120,.04)}.uq-card-head{display:flex;align-items:flex-start;justify-content:space-between;gap:14px;flex-wrap:wrap;margin-bottom:14px}.uq-card-title h4{margin:0 0 6px;color:#173b67;font-size:17px}.uq-date{color:#718096;font-size:13px}.uq-card-content{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:14px}.uq-message-panel,.uq-admin-panel{min-width:0;background:#f6f9fd;border:1px solid #e1ebf7;border-radius:12px;padding:14px;overflow-wrap:anywhere}.uq-message-panel strong,.uq-admin-panel strong{display:block;color:#234b73;margin-bottom:8px}.uq-card-content p{margin:0;white-space:pre-wrap;overflow-wrap:anywhere;line-height:1.6}.uq-attachment{margin-top:10px;display:flex;align-items:center;gap:8px;flex-wrap:wrap}.uq-attachment img{width:90px;height:70px;object-fit:cover}.uq-attachment a{display:inline-block}.uq-card .uq-answered,.uq-card .uq-pending{display:inline-block;white-space:nowrap}.uq-card[style*="display: none"]{display:none!important}@media(max-width:900px){.uq-card-content{grid-template-columns:1fr}.query-history-panel .user-query-tools{grid-template-columns:1fr!important}.query-history-panel .user-query-tools button{justify-self:start}}
</style>
</section>

<style>
.query-page{padding:28px!important;background:#f5f8fc!important;border-radius:18px!important}
.query-page h2{margin:0;color:#173b67;font-size:26px}.query-page h3{color:#234b73;margin:24px 0 14px}.query-page .hint{color:#718096}
.query-page .query-send-panel > form{background:white;border:1px solid #e4edf7;border-radius:14px;padding:20px;display:grid;gap:10px;max-width:780px}
.query-page label{font-weight:600;color:#334e68}.query-page input:not([type=file]),.query-page textarea{width:100%;box-sizing:border-box;border:1px solid #d5e1ed;border-radius:10px;padding:11px;font:inherit}
.query-page textarea{min-height:86px;height:86px;resize:vertical}.query-page input[type=file]{padding:10px;border:1px dashed #b8cbe0;border-radius:10px;background:#f8fbff}
.query-page button.btn{border:0;border-radius:9px;background:#1769aa;color:white;padding:11px 16px;font-weight:600;cursor:pointer;width:max-content}
.query-page .query-table{width:100%;border-collapse:separate;border-spacing:0;min-width:850px;background:white;border:1px solid #e5edf5;border-radius:14px;overflow:hidden}
.query-page .query-table th{background:#eaf2fb;color:#254e78;padding:14px;text-align:left;font-size:13px}
.query-page .query-table td{padding:12px;border-top:1px solid #edf2f7;vertical-align:top;color:#334155;overflow-wrap:anywhere;text-align:left}
.query-page .query-table td:nth-child(3){min-width:180px;white-space:pre-wrap;text-align:left;vertical-align:top}
.query-page img{width:96px;height:72px;object-fit:cover;border-radius:9px;border:1px solid #e2e8f0}
.query-page a{color:#1670b7;font-weight:600}.query-page .empty-state{padding:30px;text-align:center;color:#718096}

.query-title-row{display:flex;align-items:center;gap:14px;margin-bottom:18px}.query-title-row h2{margin:0}.query-brand-icon{width:48px;height:48px;display:grid;place-items:center;background:#e8f4ff;border:1px solid #c9e3f7;border-radius:14px;font-size:24px}.query-columns{display:grid;grid-template-columns:minmax(320px,0.85fr) minmax(400px,1.15fr);gap:22px;align-items:start}.query-send-panel,.query-history-panel{min-width:0}.query-send-panel form{max-width:none!important}.query-history-panel .query-table{min-width:0!important}.query-page{padding:24px!important}.query-page h3{margin-top:12px!important}@media(max-width:1100px){.query-columns{grid-template-columns:1fr}}
/* Query & Response final compact alignment */
.query-page .query-table td:nth-child(3){text-align:left!important;vertical-align:top!important;white-space:pre-wrap!important;overflow-wrap:anywhere!important}
.query-page .query-table td:nth-child(6) form,.query-page .query-form{padding:8px!important;gap:6px!important}
.query-page .query-table textarea{height:72px!important;min-height:72px!important;max-height:100px!important;resize:vertical!important}
.query-page .query-table td{padding:9px!important}
.query-page .query-table td:nth-child(6){width:30%}
.query-brand-icon svg{display:block}
</style>

<style>
.user-query-tools{display:flex;gap:10px;flex-wrap:wrap;margin:14px 0}.user-query-tools input,.user-query-tools select{border:1px solid #d5e1ed;border-radius:10px;padding:10px 12px;background:white;font:inherit}.user-query-tools input{flex:1;min-width:180px}.user-query-tools button{padding:9px 14px!important}.query-history-panel .query-table{min-width:760px!important;border-spacing:0 10px!important;border-collapse:separate!important;background:transparent!important;border:0!important}.query-history-panel .query-table th{border-radius:8px}.query-history-panel .query-table td{background:white;border-top:1px solid #e2ebf5!important;border-bottom:1px solid #e2ebf5!important;padding:15px!important}.query-history-panel .query-table td:first-child{border-left:1px solid #e2ebf5!important;border-radius:12px 0 0 12px}.query-history-panel .query-table td:last-child{border-right:1px solid #e2ebf5!important;border-radius:0 12px 12px 0}.uq-response-box{background:#f1f7ff;border:1px solid #d9e9fb;border-radius:10px;padding:12px;min-width:170px}.uq-response-box p{margin:7px 0 0;white-space:pre-wrap;overflow-wrap:anywhere}.uq-answered{color:#087d45;background:#d9f8e7;padding:5px 8px;border-radius:20px}.uq-pending{color:#b65d00;background:#fff0d2;padding:5px 8px;border-radius:20px}
</style>
<script>(()=>{const s=document.getElementById('uqSearch'),f=document.getElementById('uqStatus'),r=[...document.querySelectorAll('.uq-row')];if(!s||!f)return;function go(){r.forEach(x=>x.style.display=((f.value==='all'||x.dataset.status===f.value)&&x.dataset.search.includes(s.value.toLowerCase()))?'':'none')}s.addEventListener('input',go);f.addEventListener('change',go)})();</script>

<jsp:include page="/includes/footer.jsp"/>





