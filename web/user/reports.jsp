
<%@ page language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="/includes/header.jsp" %>

<style>
.report-wrap{max-width:1100px;margin:30px auto;padding:20px}
.report-card{background:#fff;border:1px solid #e5e7eb;border-radius:16px;padding:24px;margin-bottom:24px;box-shadow:0 4px 18px rgba(0,0,0,.04)}
.report-title{font-size:26px;font-weight:700;margin-bottom:8px;color:#172033}
.report-subtitle{color:#667085;margin-bottom:22px}
.report-grid{display:grid;grid-template-columns:1fr 1fr;gap:18px}
.report-field label{display:block;font-weight:600;margin-bottom:8px}
.report-field select{width:100%;padding:12px;border:1px solid #d0d5dd;border-radius:10px;background:white}
.report-btn{border:0;padding:12px 20px;border-radius:10px;cursor:pointer;font-weight:600;background:#2563eb;color:white}
.report-btn:hover{background:#1d4ed8}
.report-secondary{background:#111827}
.report-secondary:hover{background:#000}
.report-table{width:100%;border-collapse:collapse;margin-top:14px}
.report-table th,.report-table td{text-align:left;padding:12px;border-bottom:1px solid #e5e7eb}
.report-table th{background:#f8fafc;color:#374151}
.report-section{margin-top:28px}
.report-section h3{font-size:20px;margin-bottom:14px}
.report-info{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.report-info-item{padding:13px;border:1px solid #e5e7eb;border-radius:10px}
.report-info-item strong{display:block;color:#667085;font-size:13px;margin-bottom:5px}
.report-info-item span{color:#172033;overflow-wrap:anywhere}
.report-empty{padding:20px;background:#f8fafc;border-radius:12px;color:#667085}
.report-error{background:#fef2f2;color:#b42318;padding:12px;border-radius:10px;margin-bottom:16px}
.report-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:20px}
.report-header-print{display:none}
@media(max-width:700px){
.report-grid,.report-info{grid-template-columns:1fr}
.report-wrap{padding:12px}
.report-card{padding:18px}
.report-table{font-size:13px}
.report-table th,.report-table td{padding:8px}
}
@media print{
body{background:white!important;color:black!important}
.no-print,nav,header,footer,.sidebar,.report-generator-form{display:none!important}
.report-wrap{max-width:100%;margin:0;padding:0}
.report-card{border:none;box-shadow:none;padding:0;margin:0}
.report-header-print{display:block!important;text-align:center;border-bottom:2px solid #333;padding-bottom:15px;margin-bottom:20px}
.report-table th{background:#eee!important}
tr,.report-info-item{page-break-inside:avoid}
}
</style>

<div class="report-wrap">

    <div class="report-card report-generator-form no-print">

        <div class="report-title">Child Report Generator</div>
        <div class="report-subtitle">
            Generate, print or save your child's records as PDF.
        </div>

        <c:if test="${not empty error}">
            <div class="report-error">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form method="post"
              action="${pageContext.request.contextPath}/user/reports">

            <input type="hidden" name="csrfToken" value="${csrfToken}"/>

            <div class="report-grid">

                <div class="report-field">
                    <label for="childId">Select Child</label>

                    <select name="childId" id="childId" required>
                        <option value="">-- Select your child --</option>

                        <c:forEach items="${children}" var="ch">
                            <option value="${ch.childId}">
                                <c:out value="${ch.firstName}"/>
                                (<c:out value="${ch.childId}"/>)
                            </option>
                        </c:forEach>

                    </select>
                </div>

                <div class="report-field">
                    <label for="reportType">Report Type</label>

                    <select name="reportType" id="reportType" required>
                        <option value="PROFILE">Child Profile Report</option>
                        <option value="HEALTH">Health Report</option>
                        <option value="FULL">Full Child Report</option>
                    </select>
                </div>

            </div>

            <div class="report-actions">
                <button type="submit" class="report-btn">
                    Generate Report
                </button>
            </div>

        </form>

    </div>

    <c:if test="${generated}">

        <div class="report-card">

            <div class="report-header-print">
                <h1>Baby Care Management System</h1>
                <h2>
                    <c:choose>
                        <c:when test="${reportType == 'PROFILE'}">
                            Child Profile Report
                        </c:when>
                        <c:when test="${reportType == 'HEALTH'}">
                            Child Health Report
                        </c:when>
                        <c:otherwise>
                            Full Child Report
                        </c:otherwise>
                    </c:choose>
                </h2>
                <p>Generated on: <%= java.time.LocalDate.now() %></p>
            </div>

            <div class="report-title">
                <c:choose>
                    <c:when test="${reportType == 'PROFILE'}">
                        Child Profile Report
                    </c:when>
                    <c:when test="${reportType == 'HEALTH'}">
                        Health Report
                    </c:when>
                    <c:otherwise>
                        Full Child Report
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="report-subtitle">
                Child:
                <c:out value="${selectedChild.firstName}"/>
                |
                ID:
                <c:out value="${selectedChild.childId}"/>
            </div>

            <c:if test="${reportType == 'PROFILE' || reportType == 'FULL'}">

                <div class="report-section">
                    <h3>Child Information</h3>

                    <div class="report-info">

                        <div class="report-info-item">
                            <strong>Child ID</strong>
                            <span><c:out value="${selectedChild.childId}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Child Name</strong>
                            <span><c:out value="${selectedChild.firstName}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Date of Birth</strong>
                            <span><c:out value="${selectedChild.dob}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Gender</strong>
                            <span><c:out value="${selectedChild.gender}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Father Name</strong>
                            <span><c:out value="${selectedChild.fatherName}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Mother Name</strong>
                            <span><c:out value="${selectedChild.motherName}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Phone Number</strong>
                            <span><c:out value="${selectedChild.phone}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Country</strong>
                            <span><c:out value="${selectedChild.country}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Birth Place</strong>
                            <span><c:out value="${selectedChild.birthPlace}"/></span>
                        </div>

                        <div class="report-info-item">
                            <strong>Address</strong>
                            <span><c:out value="${selectedChild.address}"/></span>
                        </div>

                    </div>
                </div>

            </c:if>

            <c:if test="${reportType == 'HEALTH' || reportType == 'FULL'}">

                <div class="report-section">
                    <h3>Health &amp; Illness History</h3>

                    <c:choose>
                        <c:when test="${not empty illnessList}">

                            <table class="report-table">
                                <thead>
                                    <tr>
                                        <th>Illness</th>
                                        <th>Doctor</th>
                                        <th>Hospital</th>
                                        <th>Illness Date</th>
                                        <th>Treatment Date</th>
                                        <th>Treatment Place</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <c:forEach var="ill" items="${illnessList}">
                                        <tr>
                                            <td><c:out value="${ill.illnessName}"/></td>
                                            <td><c:out value="${ill.doctorName}"/></td>
                                            <td><c:out value="${ill.hospitalName}"/></td>
                                            <td><c:out value="${ill.illnessDate}"/></td>
                                            <td><c:out value="${ill.treatmentDate}"/></td>
                                            <td><c:out value="${ill.treatmentPlace}"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>

                        </c:when>

                        <c:otherwise>
                            <div class="report-empty">
                                No illness or health records are available
                                for this child.
                            </div>
                        </c:otherwise>
                    </c:choose>

                </div>

            </c:if>

            <div class="report-actions no-print">
                <button type="button"
                        class="report-btn report-secondary"
                        onclick="window.print()">
                    Print Report / Save PDF
                </button>
            </div>

        </div>

    </c:if>

</div>

<%@ include file="/includes/footer.jsp" %>
