package com.lifeline.model;

import java.sql.Timestamp;

public class Donor {
    private int id;
    private String fullName;
    private String email;
    private String phone;
    private String city;
    private String bloodGroup;
    private Timestamp regDate;

    // Constructors
    public Donor() {
    }

    public Donor(String fullName, String email, String phone, String city, String bloodGroup) {
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.city = city;
        this.bloodGroup = bloodGroup;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public Timestamp getRegDate() {
        return regDate;
    }

    public void setRegDate(Timestamp regDate) {
        this.regDate = regDate;
    }
}
