
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        <c:choose>
            <c:when test="${not empty child.childId}">Edit Child</c:when>
            <c:otherwise>Add Child</c:otherwise>
        </c:choose>
        - Baby Care
    </title>

<style>
*{
    box-sizing:border-box;
}

body{
    margin:0;
    padding:30px 18px;
    background:#f4f7fb;
    font-family:Arial,Helvetica,sans-serif;
    color:#263b5a;
}

.page-container{
    max-width:1100px;
    margin:0 auto;
}

.card{
    background:#fff;
    padding:32px;
    border:1px solid #e5eaf2;
    border-radius:18px;
    box-shadow:0 8px 30px rgba(15,23,42,.045);
}

.header{
    display:flex;
    justify-content:space-between;
    align-items:flex-start;
    gap:20px;
    flex-wrap:wrap;
    margin-bottom:28px;
    padding-bottom:22px;
    border-bottom:1px solid #edf1f7;
}

.heading-area{
    display:flex;
    align-items:flex-start;
    gap:16px;
}

.heading-icon{
    width:52px;
    height:52px;
    border-radius:14px;
    background:#eaf4ff;
    color:#087dc1;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:25px;
    flex-shrink:0;
}

h1{
    margin:0;
    font-size:26px;
    font-weight:750;
    color:#17365f;
}

.subtitle{
    color:#718096;
    margin:8px 0 0;
    font-size:14px;
    line-height:1.6;
}

.badge{
    background:#f0f7ff;
    color:#087dc1;
    padding:9px 14px;
    border-radius:30px;
    font-size:12px;
    font-weight:700;
}

.section-title{
    display:flex;
    align-items:center;
    gap:9px;
    margin:26px 0 18px;
    color:#24476d;
    font-size:15px;
    font-weight:700;
}

.section-title:before{
    content:"";
    width:4px;
    height:18px;
    background:#1497d4;
    border-radius:4px;
}

.grid-2{
    display:grid;
    grid-template-columns:repeat(2,minmax(0,1fr));
    gap:22px;
}

.form-group{
    margin-bottom:22px;
}

.full-width{
    grid-column:1/-1;
}

label{
    display:block;
    font-weight:700;
    margin-bottom:9px;
    font-size:13px;
    color:#516b8a;
}

input,select,textarea{
    width:100%;
    min-height:46px;
    padding:12px 14px;
    border:1px solid #d9e4f0;
    border-radius:10px;
    font-size:14px;
    font-family:inherit;
    background:#fff;
    color:#243b53;
    outline:none;
    transition:border-color .2s,box-shadow .2s;
}

input:focus,select:focus,textarea:focus{
    border-color:#1996d1;
    box-shadow:0 0 0 3px rgba(25,150,209,.12);
}

input::placeholder,textarea::placeholder{
    color:#9aaabd;
}

textarea{
    resize:vertical;
    min-height:110px;
}

input[type="file"]{
    min-height:auto;
    padding:11px;
    background:#f9fbfd;
    cursor:pointer;
}

input[type="file"]::file-selector-button{
    border:0;
    border-radius:8px;
    background:#e7f2ff;
    color:#087dc1;
    font-weight:700;
    padding:10px 14px;
    margin-right:12px;
    cursor:pointer;
}

.required{
    color:#e04444;
}

.error{
    background:#fff1f1;
    border:1px solid #ffdada;
    color:#b42318;
    padding:14px;
    border-radius:10px;
    margin-bottom:22px;
    font-size:14px;
}

.photo-box{
    padding:18px;
    border:1px dashed #c9d9ea;
    border-radius:13px;
    background:#f9fbfd;
}

.photo-preview{
    margin-top:15px;
    width:150px;
    height:150px;
    border-radius:14px;
    object-fit:cover;
    display:block;
    border:1px solid #e2e8f0;
}

.photo-note{
    display:block;
    margin-top:10px;
    color:#718096;
    font-size:12px;
    line-height:1.6;
}

.button-row{
    display:flex;
    gap:12px;
    margin-top:28px;
    padding-top:22px;
    border-top:1px solid #edf1f7;
    flex-wrap:wrap;
}

.btn{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    padding:13px 23px;
    border:none;
    border-radius:11px;
    font-size:14px;
    font-weight:700;
    text-decoration:none;
    cursor:pointer;
    transition:transform .2s,box-shadow .2s;
}

.btn-primary{
    background:linear-gradient(135deg,#087fc1,#18a5d5);
    color:#fff;
    box-shadow:0 5px 15px rgba(8,127,193,.20);
}

.btn-primary:hover{
    transform:translateY(-2px);
    box-shadow:0 8px 20px rgba(8,127,193,.25);
}

.btn-secondary{
    background:#edf2f7;
    color:#334155;
}

.btn-secondary:hover{
    background:#e2e8f0;
}

.helper-text{
    color:#8798ac;
    font-size:12px;
    align-self:center;
}

@media(max-width:700px){

    body{
        padding:15px 10px;
    }

    .card{
        padding:20px;
        border-radius:14px;
    }

    .grid-2{
        grid-template-columns:1fr;
        gap:0;
    }

    .full-width{
        grid-column:auto;
    }

    .header{
        flex-direction:column;
    }

    h1{
        font-size:22px;
    }

    .button-row{
        flex-direction:column;
    }

    .btn{
        width:100%;
    }

    .helper-text{
        text-align:center;
    }
}
</style>
</head>

<body>

<div class="page-container">

    <div class="card">

        <!-- Header -->
        <div class="header">

            <div class="heading-area">

                <div class="heading-icon">
                    &#128118;
                </div>

                <div>

                    <h1>
                        <c:choose>
                            <c:when test="${not empty child.childId}">
                                Edit Child Information
                            </c:when>
                            <c:otherwise>
                                Add Child Information
                            </c:otherwise>
                        </c:choose>
                    </h1>

                    <p class="subtitle">
                        Manage your child's personal information and profile.
                    </p>

                </div>

            </div>

            <div class="badge">
                BABY CARE PROFILE
            </div>

        </div>

        <!-- Error -->
        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <!-- Form -->
        <form action="${pageContext.request.contextPath}/user/child"
              method="post"
              enctype="multipart/form-data">

            <!-- CSRF -->
            <input type="hidden"
                   name="csrfToken"
                   value="<c:out value='${csrfToken}'/>">

            <!-- Tab Identity -->
            <input type="hidden"
                   name="tabId"
                   value="<c:out value='${param.tabId}'/>">

            <!-- Child ID -->
            <input type="hidden"
                   name="childId"
                   value="<c:out value='${child.childId}'/>">

            <!-- Action -->
            <c:choose>

                <c:when test="${not empty child.childId}">
                    <input type="hidden" name="action" value="update">
                </c:when>

                <c:otherwise>
                    <input type="hidden" name="action" value="insert">
                </c:otherwise>

            </c:choose>

            <!-- Personal Information -->
            <div class="section-title">
                Child Personal Information
            </div>

            <div class="grid-2">

                <!-- Child Name -->
                <div class="form-group">

                    <label for="firstName">
                        Child's Name <span class="required">*</span>
                    </label>

                    <input type="text"
                           id="firstName"
                           name="firstName"
                           maxlength="50"
                           required
                           value="<c:out value='${child.firstName}'/>"
                           placeholder="Enter child's name">
                </div>

                <!-- Father Name -->
                <div class="form-group">

                    <label for="fatherName">
                        Father's Name <span class="required">*</span>
                    </label>

                    <input type="text"
                           id="fatherName"
                           name="fatherName"
                           required
                           value="<c:out value='${child.fatherName}'/>"
                           placeholder="Enter father's name">
                </div>

                <!-- Mother Name -->
                <div class="form-group">

                    <label for="motherName">
                        Mother's Name <span class="required">*</span>
                    </label>

                    <input type="text"
                           id="motherName"
                           name="motherName"
                           required
                           value="<c:out value='${child.motherName}'/>"
                           placeholder="Enter mother's name">
                </div>

                <!-- Birth Place -->
                <div class="form-group">

                    <label for="birthPlace">
                        Birth Place <span class="required">*</span>
                    </label>

                    <input type="text"
                           id="birthPlace"
                           name="birthPlace"
                           required
                           value="<c:out value='${child.birthPlace}'/>"
                           placeholder="Enter birth place">
                </div>

                <!-- DOB -->
                <div class="form-group">

                    <label for="dob">
                        Date of Birth <span class="required">*</span>
                    </label>

                    <input type="date"
                           id="dob"
                           name="dob"
                           required
                           value="<c:out value='${child.dob}'/>">
                </div>

                <!-- Gender -->
                <div class="form-group">

                    <label for="gender">
                        Gender <span class="required">*</span>
                    </label>

                    <select id="gender" name="gender" required>

                        <option value="">Select Gender</option>

                        <option value="Male"
                            <c:if test="${child.gender eq 'Male'}">selected</c:if>>
                            Male
                        </option>

                        <option value="Female"
                            <c:if test="${child.gender eq 'Female'}">selected</c:if>>
                            Female
                        </option>

                        <option value="Other"
                            <c:if test="${child.gender eq 'Other'}">selected</c:if>>
                            Other
                        </option>

                    </select>

                </div>

                <!-- Phone -->
                <div class="form-group">

                    <label for="phone">
                        Phone Number <span class="required">*</span>
                    </label>

                    <input type="tel"
                           id="phone"
                           name="phone"
                           maxlength="10"
                           pattern="[0-9]{10}"
                           required
                           value="<c:out value='${child.phone}'/>"
                           placeholder="Enter 10-digit mobile number">
                </div>

                <!-- Country -->
                <div class="form-group">

                    <label for="country">
                        Country <span class="required">*</span>
                    </label>

                    <select id="country" name="country" required>

                        <option value="">Select Country</option>

                        <option value="India"
                            <c:if test="${child.country eq 'India'}">selected</c:if>>
                            India
                        </option>

                        <option value="Pakistan"
                            <c:if test="${child.country eq 'Pakistan'}">selected</c:if>>
                            Pakistan
                        </option>

                        <option value="Bangladesh"
                            <c:if test="${child.country eq 'Bangladesh'}">selected</c:if>>
                            Bangladesh
                        </option>

                        <option value="England"
                            <c:if test="${child.country eq 'England'}">selected</c:if>>
                            England
                        </option>

                        <option value="Thailand"
                            <c:if test="${child.country eq 'Thailand'}">selected</c:if>>
                            Thailand
                        </option>

                        <option value="Other"
                            <c:if test="${child.country eq 'Other'}">selected</c:if>>
                            Other
                        </option>

                    </select>

                </div>

            </div>

            <!-- Address -->
            <div class="section-title">
                Address Information
            </div>

            <div class="form-group full-width">

                <label for="address">
                    Address <span class="required">*</span>
                </label>

                <textarea id="address"
                          name="address"
                          maxlength="255"
                          required
                          placeholder="Enter complete address"><c:out value="${child.address}"/></textarea>

            </div>

            <!-- Photo -->
            <div class="section-title">
                Profile Photo
            </div>

            <div class="form-group full-width">

                <label for="photo">
                    Child's Photo
                </label>

                <div class="photo-box">

                    <input type="file"
                           id="photo"
                           name="photo"
                           accept=".jpg,.jpeg,.png,.gif">

                    <c:if test="${not empty child.photo}">

                        <img class="photo-preview"
                             src="${pageContext.request.contextPath}/${fn:escapeXml(child.photo)}"
                             alt="Current child photo">

                        <span class="photo-note">
                            Current photo is displayed above.
                            Select another image only if you want to replace it.
                        </span>

                    </c:if>

                    <c:if test="${empty child.photo}">

                        <span class="photo-note">
                            Supported image formats: JPG, JPEG, PNG and GIF.
                        </span>

                    </c:if>

                </div>

            </div>

            <!-- Edit Reason -->
            <c:if test="${not empty child.childId}">

                <div class="section-title">
                    Update Reason
                </div>

                <div class="form-group full-width">

                    <label for="reason">
                        Reason for Editing <span class="required">*</span>
                    </label>

                    <textarea id="reason"
                              name="reason"
                              maxlength="500"
                              required
                              placeholder="Explain why you are updating this child's details"></textarea>

                </div>

            </c:if>

            <!-- Buttons -->
            <div class="button-row">

                <button type="submit" class="btn btn-primary">

                    <c:choose>
                        <c:when test="${not empty child.childId}">
                            Update Child
                        </c:when>
                        <c:otherwise>
                            Save Child
                        </c:otherwise>
                    </c:choose>

                </button>

                <a href="${pageContext.request.contextPath}/user/child?action=list&amp;tabId=<c:out value='${param.tabId}'/>"
                   class="btn btn-secondary">
                    Cancel
                </a>

                <span class="helper-text">
                    Please verify all information before saving.
                </span>

            </div>

        </form>

    </div>

</div>

</body>
</html>
