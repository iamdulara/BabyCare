
package com.babycare.model;

import java.io.Serializable;
import java.time.LocalDate;

public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    private String userId;
    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String gender;
    private String mobile;
    private String usertype;
    private LocalDate dob;

    public String getUserId() {
        return userId;
    }

    public void setUserId(String v) {
        this.userId = v;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String v) {
        this.firstName = v;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String v) {
        this.lastName = v;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String v) {
        this.email = v;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String v) {
        this.password = v;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String v) {
        this.gender = v;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String v) {
        this.mobile = v;
    }

    public String getUsertype() {
        return usertype;
    }

    public void setUsertype(String v) {
        this.usertype = v;
    }

    public LocalDate getDob() {
        return dob;
    }

    public void setDob(LocalDate v) {
        this.dob = v;
    }

    public String getFullName() {
        String first = firstName == null ? "" : firstName;
        String last = lastName == null ? "" : lastName;
        return (first + " " + last).trim();
    }

    public boolean isAdmin() {
        return "Admin".equalsIgnoreCase(usertype);
    }

    // Creates a safe copy without password hash for session storage
    public User withoutPassword() {
        User safe = new User();

        safe.setUserId(userId);
        safe.setFirstName(firstName);
        safe.setLastName(lastName);
        safe.setEmail(email);
        safe.setGender(gender);
        safe.setMobile(mobile);
        safe.setUsertype(usertype);
        safe.setDob(dob);

        safe.setPassword(null);

        return safe;
    }
}
