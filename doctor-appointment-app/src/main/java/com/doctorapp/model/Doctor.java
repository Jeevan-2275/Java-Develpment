package com.doctorapp.model;

public class Doctor {
    private int id;
    private int userId;
    private String name; // Joined from users table
    private String email; // Joined from users table
    private String specialization;
    private String phone;
    private String photoUrl;
    private int experience;
    private double rating;

    public Doctor() {
    }

    public Doctor(int id, int userId, String name, String email, String specialization, String phone, String photoUrl, int experience, double rating) {
        this.id = id;
        this.userId = userId;
        this.name = name;
        this.email = email;
        this.specialization = specialization;
        this.phone = phone;
        this.photoUrl = photoUrl;
        this.experience = experience;
        this.rating = rating;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getPhotoUrl() { return photoUrl; }
    public void setPhotoUrl(String photoUrl) { this.photoUrl = photoUrl; }
    public int getExperience() { return experience; }
    public void setExperience(int experience) { this.experience = experience; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }
}
