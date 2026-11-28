
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Add / Update Illness"/>
</jsp:include>

<div class="sidenav">
    <jsp:include page="/includes/user-nav.jsp"/>
</div>

<style>
/* ===== Illness Form UI ===== */
.illness-page{
    max-width:1100px;
    margin:25px auto;
    padding:0 18px;
}

.illness-card{
    background:#fff;
    border:1px solid #e5eaf2;
    border-radius:18px;
    padding:30px;
    box-shadow:0 8px 30px rgba(15,23,42,.045);
}

.illness-header{
    display:flex;
    justify-content:space-between;
    align-items:flex-start;
    gap:20px;
    margin-bottom:28px;
    padding-bottom:22px;
    border-bottom:1px solid #edf1f7;
}

.illness-heading{
    display:flex;
    align-items:flex-start;
    gap:16px;
}

.illness-icon{
    width:52px;
    height:52px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:14px;
    background:#eaf4ff;
    color:#087dc1;
    font-size:24px;
    flex-shrink:0;
}

.illness-header h2{
    margin:0;
    font-size:25px;
    color:#17365f;
    font-weight:750;
}

.illness-header p{
    margin:8px 0 0;
    color:#71839a;
    font-size:14px;
    line-height:1.6;
}

.illness-badge{
    padding:9px 14px;
    border-radius:30px;
    background:#f0f7ff;
    color:#087dc1;
    font-size:12px;
    font-weight:700;
    white-space:nowrap;
}

.illness-form label{
    display:block;
    font-size:13px;
    font-weight:700;
    color:#516b8a;
    margin-bottom:9px;
}

.illness-form input,
.illness-form select{
    width:100%;
    min-height:46px;
    padding:12px 14px;
    border:1px solid #d9e4f0;
    border-radius:10px;
    background:#fff;
    color:#243b53;
    font-family:inherit;
    font-size:14px;
    outline:none;
    transition:border-color .2s, box-shadow .2s;
}

.illness-form input:focus,
.illness-form select:focus{
    border-color:#1996d1;
    box-shadow:0 0 0 3px rgba(25,150,209,.12);
}

.illness-form input::placeholder{
    color:#a0aec0;
}

.illness-field{
    margin-bottom:22px;
}

.illness-grid{
    display:grid;
    grid-template-columns:repeat(2,minmax(0,1fr));
    gap:22px;
}

.illness-section-title{
    font-size:15px;
    font-weight:700;
    color:#24476d;
    margin:25px 0 18px;
    display:flex;
    align-items:center;
    gap:8px;
}

.illness-section-title:before{
    content:"";
    width:4px;
    height:18px;
    border-radius:4px;
    background:#1497d4;
}

.illness-actions{
    display:flex;
    align-items:center;
    gap:12px;
    margin-top:28px;
    padding-top:22px;
    border-top:1px solid #edf1f7;
    flex-wrap:wrap;
}

.illness-save{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    gap:9px;
    padding:13px 24px;
    border:0;
    border-radius:11px;
    background:linear-gradient(135deg,#087fc1,#18a5d5);
    color:#fff;
    font-size:14px;
    font-weight:700;
    cursor:pointer;
    box-shadow:0 5px 15px rgba(8,127,193,.20);
    transition:transform .2s, box-shadow .2s;
}

.illness-save:hover{
    transform:translateY(-2px);
    box-shadow:0 8px 20px rgba(8,127,193,.25);
}

.illness-note{
    font-size:12px;
    color:#8798ac;
}

@media(max-width:700px){
    .illness-page{
        padding:0 10px;
        margin:15px auto;
    }

    .illness-card{
        padding:20px;
        border-radius:14px;
    }

    .illness-grid{
        grid-template-columns:1fr;
        gap:0;
    }

    .illness-header{
        flex-direction:column;
    }

    .illness-header h2{
        font-size:21px;
    }

    .illness-badge{
        align-self:flex-start;
    }

    .illness-field{
        margin-bottom:18px;
    }

    .illness-actions{
        align-items:stretch;
        flex-direction:column;
    }

    .illness-save{
        width:100%;
    }
}
</style>

<div class="illness-page">

    <div class="illness-card">

        <!-- Header -->
        <div class="illness-header">

            <div class="illness-heading">

                <div class="illness-icon">
                    &#9829;
                </div>

                <div>
                    <h2>Add / Update Illness</h2>

                    <p>
                        Manage your child's illness details,
                        doctor information and treatment records.
                    </p>
                </div>

            </div>

            <div class="illness-badge">
                BABY CARE RECORD
            </div>

        </div>

        <!-- Form -->
        <form class="illness-form"
              method="post"
              action="${pageContext.request.contextPath}/user/illness">

            <input type="hidden"
                   name="csrfToken"
                   value="<c:out value='${csrfToken}'/>">

            <input type="hidden"
                   name="action"
                   value="${empty illness.appointmentId ? 'insert' : 'update'}">

            <input type="hidden"
                   name="appointmentId"
                   value="<c:out value='${illness.appointmentId}'/>">

            <!-- Child Selection -->
            <div class="illness-field">

                <label for="childId">Select Child</label>

                <select id="childId" name="childId" required>

                    <c:forEach items="${children}" var="c">

                        <option value="<c:out value='${c.childId}'/>"
                            <c:if test="${illness.childId eq c.childId}">
                                selected
                            </c:if>>
                            <c:out value="${c.firstName}"/>
                        </option>

                    </c:forEach>

                </select>

            </div>

            <!-- Illness Information -->
            <div class="illness-section-title">
                Illness Information
            </div>

            <div class="illness-grid">

                <div class="illness-field">
                    <label for="illnessName">Illness Name</label>

                    <input id="illnessName"
                           type="text"
                           name="illnessName"
                           placeholder="Enter illness name"
                           required
                           value="<c:out value='${illness.illnessName}'/>">
                </div>

                <div class="illness-field">
                    <label for="doctorName">Doctor Name</label>

                    <input id="doctorName"
                           type="text"
                           name="doctorName"
                           placeholder="Enter doctor's name"
                           required
                           value="<c:out value='${illness.doctorName}'/>">
                </div>

                <div class="illness-field">
                    <label for="hospitalName">Hospital Name</label>

                    <input id="hospitalName"
                           type="text"
                           name="hospitalName"
                           placeholder="Enter hospital or clinic name"
                           required
                           value="<c:out value='${illness.hospitalName}'/>">
                </div>

                <div class="illness-field">
                    <label for="illnessDate">Illness Date</label>

                    <input id="illnessDate"
                           type="date"
                           name="illnessDate"
                           required
                           value="<c:out value='${illness.illnessDate}'/>">
                </div>

            </div>

            <!-- Treatment Information -->
            <div class="illness-section-title">
                Treatment Information
            </div>

            <div class="illness-grid">

                <div class="illness-field">
                    <label for="treatmentDate">Treatment Date</label>

                    <input id="treatmentDate"
                           type="date"
                           name="treatmentDate"
                           required
                           value="<c:out value='${illness.treatmentDate}'/>">
                </div>

                <div class="illness-field">
                    <label for="treatmentPlace">Treatment Place</label>

                    <input id="treatmentPlace"
                           type="text"
                           name="treatmentPlace"
                           placeholder="Enter treatment location"
                           required
                           value="<c:out value='${illness.treatmentPlace}'/>">
                </div>

            </div>

            <!-- Submit -->
            <div class="illness-actions">

                <button type="submit" class="illness-save">
                    <span>&#10003;</span>
                    Save Record
                </button>

                <div class="illness-note">
                    Please verify all information before saving.
                </div>

            </div>

        </form>

    </div>

</div>

<jsp:include page="/includes/footer.jsp"/>
