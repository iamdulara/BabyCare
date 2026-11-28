
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Child Details | Baby Care Admin</title>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 25px;
            background: #f4f6fb;
            color: #263044;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 1100px;
            margin: 20px auto;
        }

        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        h1 { margin: 0 0 7px; font-size: 27px; }
        h2 { font-size: 19px; margin: 0 0 18px; }

        .muted { color: #737d90; margin: 0; }

        .card {
            background: white;
            padding: 24px;
            border-radius: 13px;
            margin-bottom: 18px;
            box-shadow: 0 4px 20px rgba(0,0,0,.045);
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

        .item label {
            display: block;
            color: #737d90;
            font-size: 12px;
            margin-bottom: 6px;
        }

        .item strong {
            display: block;
            overflow-wrap: anywhere;
            font-size: 14px;
        }

        .actions {
            display: flex;
            gap: 9px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-block;
            padding: 11px 15px;
            border: 0;
            border-radius: 7px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }

        .back { background: #edf0f5; color: #344054; }
        .edit { background: #fff1d6; color: #946000; }
        .delete { background: #ffe8e8; color: #bd2929; }

        .table-wrap { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 550px;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #edf0f5;
            font-size: 13px;
        }

        th {
            background: #f8f9fc;
            color: #586174;
        }

        .empty {
            color: #737d90;
            text-align: center;
            padding: 20px;
        }

        .delete-form { margin: 0; }

        @media(max-width: 600px) {
            body { padding: 10px; }
            .card { padding: 17px; }
            .grid { grid-template-columns: 1fr; }
        }
    </style>

    <script>
        function confirmChildDelete(form) {
            var reason = prompt(
                "Enter the reason for deactivating this child record:"
            );

            if (reason === null) return false;

            reason = reason.trim();

            if (!reason) {
                alert("Deletion reason is mandatory.");
                return false;
            }

            if (reason.length > 500) {
                alert("Reason cannot exceed 500 characters.");
                return false;
            }

            if (!confirm(
                "Confirm deactivation of this child record?\n" +
                "Linked records will be preserved."
            )) {
                return false;
            }

            form.querySelector("[name='reason']").value = reason;
            return true;
        }
    </script>
</head>

<body>

<div class="container">

    <div class="top">
        <div>
            <h1>Child Details</h1>
            <p class="muted">Complete child and related record information</p>
        </div>

        <div class="actions">
            <a class="btn back"
               href="${pageContext.request.contextPath}/admin/child">
                Back to Children
            </a>

            <a class="btn edit"
               href="${pageContext.request.contextPath}/admin/child?action=edit&amp;id=${fn:escapeXml(child.childId)}">
                Edit Child
            </a>
        </div>
    </div>

    <c:if test="${not empty param.msg}">
        <div class="card">
            <c:out value="${param.msg}"/>
        </div>
    </c:if>

    <div class="card">
        <h2>Child Information</h2>

        <div class="grid">

            <div class="item">
                <label>Child ID</label>
                <strong><c:out value="${child.childId}"/></strong>
            </div>

            <div class="item">
                <label>Child Name</label>
                <strong><c:out value="${child.firstName}"/></strong>
            </div>

            <div class="item">
                <label>Father's Name</label>
                <strong><c:out value="${child.fatherName}"/></strong>
            </div>

            <div class="item">
                <label>Mother's Name</label>
                <strong><c:out value="${child.motherName}"/></strong>
            </div>

            <div class="item">
                <label>Date of Birth</label>
                <strong><c:out value="${child.dob}"/></strong>
            </div>

            <div class="item">
                <label>Gender</label>
                <strong><c:out value="${child.gender}"/></strong>
            </div>

            <div class="item">
                <label>Birth Place</label>
                <strong><c:out value="${child.birthPlace}"/></strong>
            </div>

            <div class="item">
                <label>Contact Number</label>
                <strong><c:out value="${child.phone}"/></strong>
            </div>

            <div class="item">
                <label>Country</label>
                <strong><c:out value="${child.country}"/></strong>
            </div>

            <div class="item">
                <label>Parent User ID</label>
                <strong><c:out value="${child.userId}"/></strong>
            </div>

            <div class="item">
                <label>Address</label>
                <strong><c:out value="${child.address}"/></strong>
            </div>

            <c:if test="${not empty child.photo}">
                <div class="item">
                    <label>Child Photo</label>
                    <img src="${pageContext.request.contextPath}/assets/uploads/${fn:escapeXml(child.photo)}"
                         alt="Child photo"
                         style="max-width:150px;max-height:150px;border-radius:10px;">
                </div>
            </c:if>

        </div>
    </div>

    <div class="card">
        <h2>Parent Information</h2>

        <c:choose>
            <c:when test="${not empty parent}">
                <div class="grid">
                    <div class="item">
                        <label>Parent Name</label>
                        <strong><c:out value="${parent.fullName}"/></strong>
                    </div>

                    <div class="item">
                        <label>Parent Email</label>
                        <strong><c:out value="${parent.email}"/></strong>
                    </div>

                    <div class="item">
                        <label>Parent Mobile</label>
                        <strong><c:out value="${parent.mobile}"/></strong>
                    </div>

                    <div class="item">
                        <label>Parent User ID</label>
                        <strong><c:out value="${parent.userId}"/></strong>
                    </div>
                </div>
            </c:when>

            <c:otherwise>
                <p class="muted">Parent information is not available.</p>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="card">
        <h2>Illness Records</h2>

        <div class="table-wrap">
            <table>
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
                    <c:forEach var="record" items="${illnessList}">
                        <tr>
                            <td><c:out value="${record.illnessName}"/></td>
                            <td><c:out value="${record.doctorName}"/></td>
                            <td><c:out value="${record.hospitalName}"/></td>
                            <td><c:out value="${record.illnessDate}"/></td>
                            <td><c:out value="${record.treatmentDate}"/></td>
                            <td><c:out value="${record.treatmentPlace}"/></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty illnessList}">
                        <tr>
                            <td colspan="6" class="empty">No illness records found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <div class="card">
        <h2>Friends</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Friend Name</th>
                        <th>Gender</th>
                        <th>Contact</th>
                        <th>Address</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="friend" items="${friends}">
                        <tr>
                            <td><c:out value="${friend.friendName}"/></td>
                            <td><c:out value="${friend.gender}"/></td>
                            <td><c:out value="${friend.phoneNo}"/></td>
                            <td><c:out value="${friend.address}"/></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty friends}">
                        <tr>
                            <td colspan="4" class="empty">No friend records found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <div class="card">
        <h2>Events</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Event Name</th>
                        <th>Type</th>
                        <th>Place</th>
                        <th>Organizer</th>
                        <th>Guests</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="event" items="${events}">
                        <tr>
                            <td><c:out value="${event.eventName}"/></td>
                            <td><c:out value="${event.eventType}"/></td>
                            <td><c:out value="${event.eventPlace}"/></td>
                            <td><c:out value="${event.eventOrganizer}"/></td>
                            <td><c:out value="${event.noOfGuest}"/></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty events}">
                        <tr>
                            <td colspan="5" class="empty">No event records found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <div class="card">
        <h2>Admin Actions</h2>

        <div class="actions">

            <a class="btn edit"
               href="${pageContext.request.contextPath}/admin/child?action=edit&amp;id=${fn:escapeXml(child.childId)}">
                Edit Child
            </a>

            <form class="delete-form"
                  method="post"
                  action="${pageContext.request.contextPath}/admin/child"
                  onsubmit="return confirmChildDelete(this);"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

                <input type="hidden" name="csrfToken"
                       value="<c:out value='${csrfToken}'/>">

                <input type="hidden" name="action" value="delete">

                <input type="hidden" name="id"
                       value="<c:out value='${child.childId}'/>">

                <input type="hidden" name="reason" value="">

                <button type="submit" class="btn delete">
                    Deactivate Child
                </button>
            </form>

        </div>
    </div>

</div>

</body>
</html>
