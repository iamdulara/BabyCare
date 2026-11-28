
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="title" value="Add / Update Event"/>
</jsp:include>

<div class="sidenav">
    <jsp:include page="/includes/user-nav.jsp"/>
</div>

<style>
.event-page{
    max-width:1100px;
    margin:25px auto;
    padding:0 18px;
}

.event-card{
    background:#fff;
    border:1px solid #e5eaf2;
    border-radius:18px;
    padding:30px;
    box-shadow:0 8px 30px rgba(15,23,42,.045);
}

.event-header{
    display:flex;
    justify-content:space-between;
    align-items:flex-start;
    gap:20px;
    flex-wrap:wrap;
    margin-bottom:28px;
    padding-bottom:22px;
    border-bottom:1px solid #edf1f7;
}

.event-heading{
    display:flex;
    align-items:flex-start;
    gap:16px;
}

.event-icon{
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

.event-header h2{
    margin:0;
    font-size:25px;
    color:#17365f;
    font-weight:750;
}

.event-header p{
    margin:8px 0 0;
    color:#71839a;
    font-size:14px;
    line-height:1.6;
}

.event-badge{
    padding:9px 14px;
    border-radius:30px;
    background:#f0f7ff;
    color:#087dc1;
    font-size:12px;
    font-weight:700;
}

.event-section-title{
    display:flex;
    align-items:center;
    gap:9px;
    margin:25px 0 18px;
    color:#24476d;
    font-size:15px;
    font-weight:700;
}

.event-section-title:before{
    content:"";
    width:4px;
    height:18px;
    border-radius:4px;
    background:#1497d4;
}

.event-grid{
    display:grid;
    grid-template-columns:repeat(2,minmax(0,1fr));
    gap:22px;
}

.event-field{
    margin-bottom:22px;
}

.event-full{
    grid-column:1/-1;
}

.event-form label{
    display:block;
    font-size:13px;
    font-weight:700;
    color:#516b8a;
    margin-bottom:9px;
}

.event-form input,
.event-form select{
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

.event-form input:focus,
.event-form select:focus{
    border-color:#1996d1;
    box-shadow:0 0 0 3px rgba(25,150,209,.12);
}

.event-form input::placeholder{
    color:#9aaabd;
}

.event-required{
    color:#e04444;
}

.event-actions{
    display:flex;
    align-items:center;
    gap:12px;
    margin-top:28px;
    padding-top:22px;
    border-top:1px solid #edf1f7;
    flex-wrap:wrap;
}

.event-save{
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

.event-save:hover{
    transform:translateY(-2px);
    box-shadow:0 8px 20px rgba(8,127,193,.25);
}

.event-cancel{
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

.event-cancel:hover{
    background:#e2e8f0;
}

.event-note{
    color:#8798ac;
    font-size:12px;
}

@media(max-width:700px){

    .event-page{
        padding:0 10px;
        margin:15px auto;
    }

    .event-card{
        padding:20px;
        border-radius:14px;
    }

    .event-grid{
        grid-template-columns:1fr;
        gap:0;
    }

    .event-full{
        grid-column:auto;
    }

    .event-header{
        flex-direction:column;
    }

    .event-header h2{
        font-size:22px;
    }

    .event-actions{
        flex-direction:column;
        align-items:stretch;
    }

    .event-save,
    .event-cancel{
        width:100%;
    }

    .event-note{
        text-align:center;
    }
}
</style>

<div class="event-page">

    <div class="event-card">

        <!-- Header -->
        <div class="event-header">

            <div class="event-heading">

                <div class="event-icon">
                    &#128197;
                </div>

                <div>

                    <h2>Add / Update Event</h2>

                    <p>
                        Manage your child's events, celebrations and activities.
                    </p>

                </div>

            </div>

            <div class="event-badge">
                EVENT MANAGEMENT
            </div>

        </div>

        <!-- Form -->
        <form class="event-form"
              method="post"
              action="${pageContext.request.contextPath}/user/event">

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
                   value="${empty event.eventId ? 'insert' : 'update'}">

            <!-- Event ID -->
            <input type="hidden"
                   name="eventId"
                   value="<c:out value='${event.eventId}'/>">

            <!-- Event Information -->
            <div class="event-section-title">
                Event Information
            </div>

            <div class="event-grid">

                <!-- Child -->
                <div class="event-field event-full">

                    <label for="childId">
                        Select Child <span class="event-required">*</span>
                    </label>

                    <select id="childId" name="childId" required>

                        <option value="">Select Child</option>

                        <c:forEach items="${children}" var="c">

                            <option value="<c:out value='${c.childId}'/>"
                                <c:if test="${event.childId eq c.childId}">
                                    selected
                                </c:if>>
                                <c:out value="${c.firstName}"/>
                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- Event Name -->
                <div class="event-field">

                    <label for="eventName">
                        Event Name <span class="event-required">*</span>
                    </label>

                    <input type="text"
                           id="eventName"
                           name="eventName"
                           required
                           value="<c:out value='${event.eventName}'/>"
                           placeholder="Enter event name">

                </div>

                <!-- Event Type -->
                <div class="event-field">

                    <label for="eventType">
                        Event Type <span class="event-required">*</span>
                    </label>

                    <input type="text"
                           id="eventType"
                           name="eventType"
                           required
                           value="<c:out value='${event.eventType}'/>"
                           placeholder="Birthday, school event, etc.">

                </div>

                <!-- Event Place -->
                <div class="event-field">

                    <label for="eventPlace">
                        Event Place <span class="event-required">*</span>
                    </label>

                    <input type="text"
                           id="eventPlace"
                           name="eventPlace"
                           required
                           value="<c:out value='${event.eventPlace}'/>"
                           placeholder="Enter event location">

                </div>

                <!-- Number of Guests -->
                <div class="event-field">

                    <label for="noOfGuest">
                        Number of Guests <span class="event-required">*</span>
                    </label>

                    <input type="number"
                           id="noOfGuest"
                           name="noOfGuest"
                           min="0"
                           required
                           value="<c:out value='${event.noOfGuest}'/>"
                           placeholder="Enter guest count">

                </div>

                <!-- Organizer -->
                <div class="event-field event-full">

                    <label for="eventOrganizer">
                        Organizer <span class="event-required">*</span>
                    </label>

                    <input type="text"
                           id="eventOrganizer"
                           name="eventOrganizer"
                           required
                           value="<c:out value='${event.eventOrganizer}'/>"
                           placeholder="Enter organizer name">

                </div>

            </div>

            <!-- Actions -->
            <div class="event-actions">

                <button type="submit" class="event-save">
                    <span>&#10003;</span>
                    Save Event
                </button>

                <a href="${pageContext.request.contextPath}/user/event?action=list&amp;tabId=<c:out value='${param.tabId}'/>"
                   class="event-cancel">
                    Cancel
                </a>

                <span class="event-note">
                    Please verify the event details before saving.
                </span>

            </div>

        </form>

    </div>

</div>

<jsp:include page="/includes/footer.jsp"/>
