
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
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px 15px;
            background: #f4f7fb;
            font-family: Arial, Helvetica, sans-serif;
            color: #263238;
        }

        .page-container {
            max-width: 900px;
            margin: 0 auto;
        }

        .card {
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.08);
        }

        h1 {
            margin: 0 0 8px;
            color: #263b5a;
            font-size: 27px;
        }

        .subtitle {
            color: #718096;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .grid-2 {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 14px;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #d5dce5;
            border-radius: 7px;
            font-size: 14px;
            background: #fff;
            color: #263238;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #4285f4;
            box-shadow: 0 0 0 2px rgba(66,133,244,0.12);
        }

        textarea {
            resize: vertical;
            min-height: 85px;
        }

        .error {
            background: #fff0f0;
            color: #b42318;
            padding: 12px;
            border-radius: 7px;
            margin-bottom: 20px;
        }

        .photo-preview {
            margin-top: 10px;
            max-width: 120px;
            max-height: 120px;
            border-radius: 8px;
            object-fit: cover;
            display: block;
        }

        .button-row {
            display: flex;
            gap: 12px;
            margin-top: 12px;
        }

        .btn {
            display: inline-block;
            padding: 12px 22px;
            border: none;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-primary {
            background: #2878d0;
            color: #fff;
        }

        .btn-secondary {
            background: #e8edf3;
            color: #263238;
        }

        .required {
            color: #d93025;
        }

        @media (max-width: 650px) {
            .grid-2 {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .full-width {
                grid-column: auto;
            }

            .card {
                padding: 20px;
            }

            .button-row {
                flex-direction: column;
            }

            .btn {
                text-align: center;
            }
        }
    </style>
</head>

<body>

<div class="page-container">
    <div class="card">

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
            Enter the child's information carefully.
        </p>

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/child"
              method="post"
              enctype="multipart/form-data"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

            <input type="hidden" name="csrfToken"
                   value="<c:out value='${csrfToken}'/>">

            <input type="hidden" name="childId"
                   value="<c:out value='${child.childId}'/>">

            <c:choose>
                <c:when test="${not empty child.childId}">
                    <input type="hidden" name="action" value="update">
                </c:when>
                <c:otherwise>
                    <input type="hidden" name="action" value="insert">
                </c:otherwise>
            </c:choose>

            <div class="grid-2">

                <div class="form-group">
                    <label for="firstName">Child's Name <span class="required">*</span></label>
                    <input type="text" id="firstName" name="firstName"
                           maxlength="50" required
                           value="<c:out value='${child.firstName}'/>"
                           placeholder="Enter child's name">
                </div>

                <div class="form-group">
                    <label for="fatherName">Father's Name <span class="required">*</span></label>
                    <input type="text" id="fatherName" name="fatherName"
                           required
                           value="<c:out value='${child.fatherName}'/>"
                           placeholder="Enter father's name">
                </div>

                <div class="form-group">
                    <label for="motherName">Mother's Name <span class="required">*</span></label>
                    <input type="text" id="motherName" name="motherName"
                           required
                           value="<c:out value='${child.motherName}'/>"
                           placeholder="Enter mother's name">
                </div>

                <div class="form-group">
                    <label for="birthPlace">Birth Place <span class="required">*</span></label>
                    <input type="text" id="birthPlace" name="birthPlace"
                           required
                           value="<c:out value='${child.birthPlace}'/>"
                           placeholder="Enter birth place">
                </div>

                <div class="form-group">
                    <label for="dob">Date of Birth <span class="required">*</span></label>
                    <input type="date" id="dob" name="dob"
                           required
                           value="<c:out value='${child.dob}'/>">
                </div>

                <div class="form-group">
                    <label for="gender">Gender <span class="required">*</span></label>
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

                <div class="form-group">
                    <label for="phone">Phone Number <span class="required">*</span></label>
                    <input type="tel" id="phone" name="phone"
                           maxlength="10" pattern="[0-9]{10}" required
                           value="<c:out value='${child.phone}'/>"
                           placeholder="Enter 10-digit mobile number">
                </div>

                <div class="form-group">
                    <label for="country">Country <span class="required">*</span></label>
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

                <div class="form-group full-width">
                    <label for="address">Address <span class="required">*</span></label>
                    <textarea id="address" name="address"
                              maxlength="255" required
                              placeholder="Enter complete address"><c:out value="${child.address}"/></textarea>
                </div>

                <div class="form-group full-width">
                    <label for="photo">Child's Photo</label>
                    <input type="file" id="photo" name="photo"
                           accept=".jpg,.jpeg,.png,.gif">
                    <c:if test="${not empty child.photo}">
                        <img class="photo-preview"
                             src="${pageContext.request.contextPath}/${fn:escapeXml(child.photo)}"
                             alt="Current child photo">
                        <small>Choose a new image only if you want to change the current photo.</small>
                    </c:if>
                </div>

                <c:if test="${not empty child.childId}">
                    <div class="form-group full-width">
                        <label for="reason">
                            Reason for Editing <span class="required">*</span>
                        </label>
                        <textarea id="reason" name="reason"
                                  maxlength="500" required
                                  placeholder="Explain why you are updating this child's details"></textarea>
                    </div>
                </c:if>

            </div>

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

                <a href="${pageContext.request.contextPath}/user/child"
                   class="btn btn-secondary">
                    Cancel
                </a>
            </div>

        </form>
    </div>
</div>

</body>
</html>
