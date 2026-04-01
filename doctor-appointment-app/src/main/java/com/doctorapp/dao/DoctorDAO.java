package com.doctorapp.dao;

import com.doctorapp.model.Doctor;
import com.doctorapp.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DoctorDAO {
    // Add doctor profile details
    public boolean addDoctor(Doctor doctor) {
        String sql = "INSERT INTO doctors(user_id, specialization, phone, photo_url, experience, rating) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, doctor.getUserId());
            ps.setString(2, doctor.getSpecialization());
            ps.setString(3, doctor.getPhone());
            ps.setString(4, doctor.getPhotoUrl());
            ps.setInt(5, doctor.getExperience());
            ps.setDouble(6, doctor.getRating());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get all doctors with user details joined
    public List<Doctor> getAllDoctors() {
        List<Doctor> list = new ArrayList<>();
        String sql = "SELECT d.id, d.user_id, u.name, u.email, d.specialization, d.phone, d.photo_url, d.experience, d.rating " +
                     "FROM doctors d JOIN users u ON d.user_id = u.id ORDER BY d.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Doctor(rs.getInt("id"), rs.getInt("user_id"),
                        rs.getString("name"), rs.getString("email"),
                        rs.getString("specialization"), rs.getString("phone"),
                        rs.getString("photo_url"), rs.getInt("experience"),
                        rs.getDouble("rating")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get specific doctor profile by generic user id
    public Doctor getDoctorByUserId(int userId) {
        String sql = "SELECT d.id, d.user_id, u.name, u.email, d.specialization, d.phone, d.photo_url, d.experience, d.rating " +
                     "FROM doctors d JOIN users u ON d.user_id = u.id WHERE d.user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Doctor(rs.getInt("id"), rs.getInt("user_id"),
                        rs.getString("name"), rs.getString("email"),
                        rs.getString("specialization"), rs.getString("phone"),
                        rs.getString("photo_url"), rs.getInt("experience"),
                        rs.getDouble("rating"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // Profile not completed yet
    }
}
