
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Add / Update Friend"/>
</jsp:include>

<div class="sidenav">
    <jsp:include page="/includes/user-nav.jsp"/>
</div>

<style>
.friend-page{
    max-width:1100px;
    margin:25px auto;
    padding:0 18px;
}

.friend-card{
    background:#fff;
    border:1px solid #e5eaf2;
    border-radius:18px;
    padding:30px;
    box-shadow:0 8px 30px rgba(15,23,42,.045);
}

.friend-header{
    display:flex;
    justify-content:space-between;
    align-items:flex-start;
    gap:20px;
    flex-wrap:wrap;
    margin-bottom:28px;
    padding-bottom:22px;
    border-bottom:1px solid #edf1f7;
}

.friend-heading{
    display:flex;
    align-items:flex-start;
    gap:16px;
}

.friend-icon{
    width:52px;
    height:52px;
    border-radius:14px;
    background:#eaf4ff;
    color:#087dc1;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:24px;
    flex-shrink:0;
}

.friend-header h2{
    margin:0;
    font-size:25px;
    color:#17365f;
    font-weight:750;
}

.friend-header p{
    margin:8px 0 0;
    color:#71839a;
    font-size:14px;
    line-height:1.6;
}

.friend-badge{
    padding:9px 14px;
    border-radius:30px;
    background:#f0f7ff;
    color:#087dc1;
    font-size:12px;
    font-weight:700;
}

.friend-section-title{
    display:flex;
    align-items:center;
    gap:9px;
    margin:25px 0 18px;
    color:#24476d;
    font-size:15px;
    font-weight:700;
}

.friend-section-title:before{
    content:"";
    width:4px;
    height:18px;
    border-radius:4px;
    background:#1497d4;
}

.friend-grid{
    display:grid;
    grid-template-columns:repeat(2,minmax(0,1fr));
    gap:22px;
}

.friend-field{
    margin-bottom:22px;
}

.friend-full{
    grid-column:1/-1;
}

.friend-form label{
    display:block;
    font-size:13px;
    font-weight:700;
    color:#516b8a;
    margin-bottom:9px;
}

.friend-form input,
.friend-form select{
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
    transition:border-color .2s,box-shadow .2s;
}

.friend-form input:focus,
.friend-form select:focus{
    border-color:#1996d1;
    box-shadow:0 0 0 3px rgba(25,150,209,.12);
}

.friend-form input::placeholder{
    color:#9aaabd;
}

.friend-required{
    color:#e04444;
}

.friend-actions{
    display:flex;
    align-items:center;
    gap:12px;
    margin-top:28px;
    padding-top:22px;
    border-top:1px solid #edf1f7;
    flex-wrap:wrap;
}

.friend-save{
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
    transition:transform .2s,box-shadow .2s;
}

.friend-save:hover{
    transform:translateY(-2px);
    box-shadow:0 8px 20px rgba(8,127,193,.25);
}

.friend-cancel{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    padding:13px 23px;
    border-radius:11px;
    background:#edf2f7;
    color:#334155;
    text-decoration:none;
    font-size:14px;
    font-weight:700;
    transition:background .2s;
}

.friend-cancel:hover{
    background:#e2e8f0;
}

.friend-note{
    color:#8798ac;
    font-size:12px;
}

@media(max-width:700px){

    .friend-page{
        padding:0 10px;
        margin:15px auto;
    }

    .friend-card{
        padding:20px;
        border-radius:14px;
    }

    .friend-grid{
        grid-template-columns:1fr;
        gap:0;
    }

    .friend-full{
        grid-column:auto;
    }

    .friend-header{
        flex-direction:column;
    }

    .friend-header h2{
        font-size:22px;
    }

    .friend-actions{
        flex-direction:column;
        align-items:stretch;
    }

    .friend-save,
    .friend-cancel{
        width:100%;
    }

    .friend-note{
        text-align:center;
    }
}
</style>

<div class="friend-page">

    <div class="friend-card">

        <!-- Header -->
        <div class="friend-header">

            <div class="friend-heading">

                <div class="friend-icon">
                    &#128101;
                </div>

                <div>

                    <h2>Add / Update Friend</h2>

                    <p>
                        Manage your child's friends and their contact information.
                    </p>

                </div>

            </div>

            <div class="friend-badge">
                FRIEND PROFILE
            </div>

        </div>

        <!-- Form -->
        <form class="friend-form"
              method="post"
              action="${pageContext.request.contextPath}/user/friend">

            <!-- CSRF -->
            <input type="hidden"
                   name="csrfToken"
                   value="<c:out value='${csrfToken}'/>">

            <!-- Tab Identity -->
            <input type="hidden"
                   name="tabId"
                   value="<c:out value='${param.tabId}'/>">

            <!-- Action -->
            <input type="hidden"
                   name="action"
                   value="${empty friend.friendId ? 'insert' : 'update'}">

            <!-- Friend ID -->
            <input type="hidden"
                   name="friendId"
                   value="<c:out value='${friend.friendId}'/>">

            <!-- Friend Information -->
            <div class="friend-section-title">
                Friend Information
            </div>

            <div class="friend-grid">

                <!-- Child -->
                <div class="friend-field friend-full">

                    <label for="childId">
                        Select Child <span class="friend-required">*</span>
                    </label>

                    <select id="childId" name="childId" required>

                        <option value="">Select Child</option>

                        <c:forEach items="${children}" var="c">

                            <option value="<c:out value='${c.childId}'/>"
                                <c:if test="${friend.childId eq c.childId}">
                                    selected
                                </c:if>>
                                <c:out value="${c.firstName}"/>
                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- Friend Name -->
                <div class="friend-field">

                    <label for="friendName">
                        Friend Name <span class="friend-required">*</span>
                    </label>

                    <input type="text"
                           id="friendName"
                           name="friendName"
                           required
                           value="<c:out value='${friend.friendName}'/>"
                           placeholder="Enter friend's name">

                </div>

                <!-- Address -->
                <div class="friend-field">

                    <label for="address">
                        Address <span class="friend-required">*</span>
                    </label>

                    <input type="text"
                           id="address"
                           name="address"
                           required
                           value="<c:out value='${friend.address}'/>"
                           placeholder="Enter friend's address">

                </div>

                <!-- Gender -->
                <div class="friend-field">

                    <label for="gender">
                        Gender
                    </label>

                    <select id="gender" name="gender">

                        <option value="Male"
                            <c:if test="${friend.gender eq 'Male'}">selected</c:if>>
                            Male
                        </option>

                        <option value="Female"
                            <c:if test="${friend.gender eq 'Female'}">selected</c:if>>
                            Female
                        </option>

                        <option value="Other"
                            <c:if test="${friend.gender eq 'Other'}">selected</c:if>>
                            Other
                        </option>

                    </select>

                </div>

                <!-- Phone -->
                <div class="friend-field">

                    <label for="phoneNo">
                        Parent Phone <span class="friend-required">*</span>
                    </label>

                    <input type="tel"
                           id="phoneNo"
                           name="phoneNo"
                           required
                           value="<c:out value='${friend.phoneNo}'/>"
                           placeholder="Enter parent phone number">

                </div>

            </div>

            <!-- Actions -->
            <div class="friend-actions">

                <button type="submit" class="friend-save">
                    <span>&#10003;</span>
                    Save Friend
                </button>

                <a href="${pageContext.request.contextPath}/user/friend?action=list&amp;tabId=<c:out value='${param.tabId}'/>"
                   class="friend-cancel">
                    Cancel
                </a>

                <span class="friend-note">
                    Please verify the information before saving.
                </span>

            </div>

        </form>

    </div>

</div>

<jsp:include page="/includes/footer.jsp"/>
