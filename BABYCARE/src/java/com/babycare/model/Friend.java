package com.babycare.model;

import java.io.Serializable;

/**
 * Maps Friend table (Synopsis 7.4).
 * 'phoneNo' -> DB column 'phone_no'. 'childName' comes from JOIN.
 */
public class Friend implements Serializable {

    private String friendId, childId, friendName, address, gender, phoneNo, childName;

    public String getFriendId()         { return friendId; }
    public void setFriendId(String v)   { this.friendId = v; }
    public String getChildId()          { return childId; }
    public void setChildId(String v)    { this.childId = v; }
    public String getFriendName()       { return friendName; }
    public void setFriendName(String v) { this.friendName = v; }
    public String getAddress()          { return address; }
    public void setAddress(String v)    { this.address = v; }
    public String getGender()           { return gender; }
    public void setGender(String v)     { this.gender = v; }
    public String getPhoneNo()          { return phoneNo; }
    public void setPhoneNo(String v)    { this.phoneNo = v; }
    public String getChildName()        { return childName; }
    public void setChildName(String v)  { this.childName = v; }
}