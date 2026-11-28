package com.babycare.model;

import java.io.Serializable;
import java.time.LocalDate;

/**
 * Maps Illness_rec table (Synopsis 7.4).
 * 'childName' is a read-only field filled by a JOIN with Childinfo.
 */
public class Illness implements Serializable {

    private String appointmentId, childId, illnessName, doctorName,
                   hospitalName, treatmentPlace, childName;
    private LocalDate illnessDate, treatmentDate;

    public String getAppointmentId()       { return appointmentId; }
    public void setAppointmentId(String v) { this.appointmentId = v; }
    public String getChildId()             { return childId; }
    public void setChildId(String v)       { this.childId = v; }
    public String getIllnessName()         { return illnessName; }
    public void setIllnessName(String v)   { this.illnessName = v; }
    public String getDoctorName()          { return doctorName; }
    public void setDoctorName(String v)    { this.doctorName = v; }
    public String getHospitalName()        { return hospitalName; }
    public void setHospitalName(String v)  { this.hospitalName = v; }
    public String getTreatmentPlace()      { return treatmentPlace; }
    public void setTreatmentPlace(String v){ this.treatmentPlace = v; }
    public String getChildName()           { return childName; }
    public void setChildName(String v)     { this.childName = v; }
    public LocalDate getIllnessDate()      { return illnessDate; }
    public void setIllnessDate(LocalDate v){ this.illnessDate = v; }
    public LocalDate getTreatmentDate()    { return treatmentDate; }
    public void setTreatmentDate(LocalDate v){ this.treatmentDate = v; }
}