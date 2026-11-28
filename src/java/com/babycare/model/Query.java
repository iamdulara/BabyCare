package com.babycare.model;

import java.io.Serializable;
import java.time.LocalDate;

/**
 * Maps Query table (Synopsis 7.4).
 * 'queryDate' -> DB column 'q_date'. 'userName' comes from JOIN.
 */
public class Query implements Serializable {

    private String queryId, userId, email, contact, subject, message,
                   response, attachment, userName;
    private LocalDate queryDate;

    public String getQueryId()          { return queryId; }
    public void setQueryId(String v)    { this.queryId = v; }
    public String getUserId()           { return userId; }
    public void setUserId(String v)     { this.userId = v; }
    public String getEmail()            { return email; }
    public void setEmail(String v)      { this.email = v; }
    public String getContact()          { return contact; }
    public void setContact(String v)    { this.contact = v; }
    public String getSubject()          { return subject; }
    public void setSubject(String v)    { this.subject = v; }
    public String getMessage()          { return message; }
    public void setMessage(String v)    { this.message = v; }
    public String getResponse()         { return response; }
    public void setResponse(String v)   { this.response = v; }
    public String getAttachment()       { return attachment; }
    public void setAttachment(String v) { this.attachment = v; }
    public String getUserName()         { return userName; }
    public void setUserName(String v)   { this.userName = v; }
    public LocalDate getQueryDate()     { return queryDate; }
    public void setQueryDate(LocalDate v){ this.queryDate = v; }

    public boolean isAnswered() {
        return response != null && !response.trim().isEmpty();
    }
}