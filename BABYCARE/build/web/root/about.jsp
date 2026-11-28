<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<jsp:include page="/includes/header.jsp"><jsp:param name="title" value="About Us"/></jsp:include>

<div class="website-page-card">
    <h2 class="website-title-with-icon"><svg class="page-title-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7h.01"/></svg><span>About Baby Care System</span></h2>
    <p>
        Baby Care is a web-based application developed to maintain and manage complete child
        information digitally. Traditional child record keeping is manual and paper based, which
        leads to data loss, duplication and slow retrieval. Baby Care replaces that with a
        centralised, secure and easy-to-use database system.
    </p>

    <h3>Website Details</h3>
    <table class="data">
        <tr><th style="width:230px">Maker / Developer</th><td>MD Dulare</td></tr>
        <tr><th>Enrollment No.</th><td>2501716141</td></tr>
        <tr><th>Study Centre Code</th><td>07162 (P)</td></tr>
        <tr><th>Project Guide</th><td>Mr. Gyanendra Shukla</td></tr>
        <tr><th>Course / Project Code</th><td>MCA (3rd Semester) &ndash; MCSP-232</td></tr>
        <tr><th>University</th><td>Indira Gandhi National Open University (IGNOU)</td></tr>
        <tr><th>Version</th><td>1.0</td></tr>
        <tr><th>Date of Launch</th><td>June 2026</td></tr>
        <tr><th>Application Type</th><td>Web Application (RDBMS based)</td></tr>
        <tr><th>Technology</th><td>Java (JSP, Servlets), MySQL, Apache Tomcat 9, HTML, CSS, JavaScript</td></tr>
        <tr><th>IDE</th><td>NetBeans IDE</td></tr>
    </table>

    <h3>What This Website Offers</h3>
    <ul class="bullets">
        <li>Secure Sign Up, Sign In and OTP based password recovery</li>
        <li>Child information &ndash; add, view, update and remove</li>
        <li>Illness / treatment record maintenance and history</li>
        <li>Friend and event records (birthday, guests, organiser)</li>
        <li>Food &amp; baby product catalogue maintained by the administrator</li>
        <li>Query &amp; Response communication with the administrator</li>
        <li>Master search across child, illness, friend, event and product records</li>
    </ul>
</div>

<jsp:include page="/includes/footer.jsp"/>