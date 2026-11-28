
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Child | Baby Care Admin</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 25px;
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            color: #263044;
        }

        .container {
            max-width: 850px;
            margin: 25px auto;
            background: #fff;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 5px 25px rgba(0,0,0,.07);
        }

        h1 {
            margin: 0 0 8px;
            font-size: 27px;
        }

        .subtitle {
            color: #737d90;
            margin-bottom: 25px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 14px;
            font-weight: 600;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #dce1eb;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: #fff;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #536dfe;
        }

        textarea {
            min-height: 95px;
            resize: vertical;
        }

        .required {
            color: #e04444;
        }

        .error {
            background: #fff0f0;
            color: #b42318;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
        }

        .reason-box {
            margin-top: 25px;
            padding: 18px;
            background: #fff9e9;
            border: 1px solid #f1dfae;
            border-radius: 10px;
        }

        .reason-box label {
            color: #805b00;
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .btn {
            border: 0;
            border-radius: 8px;
            padding: 12px 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .save {
            background: #536dfe;
            color: #fff;
        }

        .cancel {
            background: #edf0f5;
            color: #344054;
        }

        .photo-info {
            color: #737d90;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            body {
                padding: 10px;
            }

            .container {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .field.full {
                grid-column: auto;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Edit Child Information</h1>
    <p class="subtitle">
        Update the child's details. Your reason for editing will be recorded.
    </p>

    <c:if test="${not empty error}">
        <div class="error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <form method="post"
          action="${pageContext.request.contextPath}/admin/child"><input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">
<input type="hidden" name="action" value="update">

        <input type="hidden" name="childId"
               value="<c:out value='${child.childId}'/>">

        <div class="form-grid">

            <div class="field">
                <label>Child Name <span class="required">*</span></label>
                <input type="text" name="firstName" maxlength="50"
                       required
                       value="<c:out value='${child.firstName}'/>">
            </div>

            <div class="field">
                <label>Father's Name <span class="required">*</span></label>
                <input type="text" name="fatherName" maxlength="50"
                       required
                       value="<c:out value='${child.fatherName}'/>">
            </div>

            <div class="field">
                <label>Mother's Name <span class="required">*</span></label>
                <input type="text" name="motherName" maxlength="50"
                       required
                       value="<c:out value='${child.motherName}'/>">
            </div>

            <div class="field">
                <label>Birth Place <span class="required">*</span></label>
                <input type="text" name="birthPlace" maxlength="50"
                       required
                       value="<c:out value='${child.birthPlace}'/>">
            </div>

            <div class="field">
                <label>Date of Birth <span class="required">*</span></label>
                <input type="date" name="dob" required
                       value="<c:out value='${child.dob}'/>">
            </div>

            <div class="field">
                <label>Gender <span class="required">*</span></label>
                <select name="gender" required>
                    <option value="">Select Gender</option>
                    <option value="Male"
                        ${child.gender eq 'Male' ? 'selected' : ''}>
                        Male
                    </option>
                    <option value="Female"
                        ${child.gender eq 'Female' ? 'selected' : ''}>
                        Female
                    </option>
                    <option value="Other"
                        ${child.gender eq 'Other' ? 'selected' : ''}>
                        Other
                    </option>
                </select>
            </div>

            <div class="field">
                <label>Contact Number <span class="required">*</span></label>
                <input type="tel" name="phone" maxlength="15"
                       required
                       value="<c:out value='${child.phone}'/>">
            </div>

            <div class="field">
                <label>Country <span class="required">*</span></label>
                <input type="text" name="country" maxlength="50"
                       required
                       value="<c:out value='${child.country}'/>">
            </div>

            <div class="field full">
                <label>Address <span class="required">*</span></label>
                <textarea name="address" maxlength="255"
                          required><c:out value="${child.address}"/></textarea>
            </div>

            <div class="field full">
                <label>Child Photo</label>
                <p class="photo-info">
                    Existing photo will be preserved during this edit.
                </p>
            </div>

        </div>

        <div class="reason-box">
            <div class="field">
                <label>
                    Reason for Editing <span class="required">*</span>
                </label>

                <textarea name="reason" maxlength="500" required
                          placeholder="Explain why you are changing this child's information..."></textarea>
            </div>
        </div>

        <div class="actions">
            <button type="submit" class="btn save">
                Save Changes
            </button>

            <a class="btn cancel"
               href="${pageContext.request.contextPath}/admin/child">
                Cancel
            </a>
        </div>

    </form>

</div>

</body>
</html>
