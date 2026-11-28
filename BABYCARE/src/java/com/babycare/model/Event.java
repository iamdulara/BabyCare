package com.babycare.model;

import java.io.Serializable;

/**
 * Maps Event table (Synopsis 7.4).
 * 'noOfGuest' -> DB column 'no_of_guest' (INT).
 */
public class Event implements Serializable {

    private String eventId, childId, eventName, eventType, eventPlace,
                   eventOrganizer, childName;
    private int noOfGuest;

    public String getEventId()            { return eventId; }
    public void setEventId(String v)      { this.eventId = v; }
    public String getChildId()            { return childId; }
    public void setChildId(String v)      { this.childId = v; }
    public String getEventName()          { return eventName; }
    public void setEventName(String v)    { this.eventName = v; }
    public String getEventType()          { return eventType; }
    public void setEventType(String v)    { this.eventType = v; }
    public String getEventPlace()         { return eventPlace; }
    public void setEventPlace(String v)   { this.eventPlace = v; }
    public String getEventOrganizer()     { return eventOrganizer; }
    public void setEventOrganizer(String v){ this.eventOrganizer = v; }
    public String getChildName()          { return childName; }
    public void setChildName(String v)    { this.childName = v; }
    public int getNoOfGuest()             { return noOfGuest; }
    public void setNoOfGuest(int v)       { this.noOfGuest = v; }
}