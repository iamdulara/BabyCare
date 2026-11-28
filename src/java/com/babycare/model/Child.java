
package com.babycare.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.Period;

/**
 * Maps Childinfo table.
 * Parent information is additionally populated for Admin search.
 */
public class Child implements Serializable {

    private String childId, userId, firstName, fatherName, motherName,
                   birthPlace, gender, address, phone, country, photo;

    private String parentName, parentEmail;

    private LocalDate dob;

    public String getChildId()          { return childId; }
    public void setChildId(String v)    { this.childId = v; }

    public String getUserId()           { return userId; }
    public void setUserId(String v)     { this.userId = v; }

    public String getFirstName()        { return firstName; }
    public void setFirstName(String v)  { this.firstName = v; }

    public String getFatherName()       { return fatherName; }
    public void setFatherName(String v) { this.fatherName = v; }

    public String getMotherName()       { return motherName; }
    public void setMotherName(String v) { this.motherName = v; }

    public String getBirthPlace()       { return birthPlace; }
    public void setBirthPlace(String v) { this.birthPlace = v; }

    public String getGender()           { return gender; }
    public void setGender(String v)     { this.gender = v; }

    public String getAddress()          { return address; }
    public void setAddress(String v)    { this.address = v; }

    public String getPhone()            { return phone; }
    public void setPhone(String v)      { this.phone = v; }

    public String getCountry()           { return country; }
    public void setCountry(String v)     { this.country = v; }

    public String getPhoto()            { return photo; }
    public void setPhoto(String v)       { this.photo = v; }

    public LocalDate getDob()           { return dob; }
    public void setDob(LocalDate v)     { this.dob = v; }

    public String getParentName()        { return parentName; }
    public void setParentName(String v)  { this.parentName = v; }

    public String getParentEmail()       { return parentEmail; }
    public void setParentEmail(String v) { this.parentEmail = v; }

    /** Age shown in reports, e.g. "2 yr 3 mo". */
    public String getAge() {
        if (dob == null) return "-";
        Period p = Period.between(dob, LocalDate.now());
        return p.getYears() + " yr " + p.getMonths() + " mo";
    }
}
