package com.doctorapp.dao;

import com.doctorapp.model.Appointment;
import com.doctorapp.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    public boolean bookAppointment(Appointment appt) {
        String sql = "INSERT INTO appointments(patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, appt.getPatientId());
            ps.setInt(2, appt.getDoctorId());
            ps.setString(3, appt.getAppointmentDate());
            ps.setString(4, appt.getAppointmentTime());
            ps.setString(5, appt.getReason());
            ps.setString(6, "PENDING");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private List<Appointment> fetchAppointments(String sql, int parameterId) {
        List<Appointment> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, parameterId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Appointment(rs.getInt("id"), rs.getInt("patient_id"), rs.getString("patient_name"),
                            rs.getInt("doctor_id"), rs.getString("doctor_name"),
                            rs.getString("appointment_date"), rs.getString("appointment_time"),
                            rs.getString("reason"), rs.getString("status")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Appointment> getAppointmentsByPatient(int patientId) {
        String sql = "SELECT a.id, a.patient_id, p.name AS patient_name, a.doctor_id, d_u.name AS doctor_name, " +
                     "a.appointment_date, a.appointment_time, a.reason, a.status " +
                     "FROM appointments a " +
                     "JOIN users p ON a.patient_id = p.id " +
                     "JOIN doctors d ON a.doctor_id = d.id " +
                     "JOIN users d_u ON d.user_id = d_u.id " +
                     "WHERE a.patient_id = ? ORDER BY a.appointment_date DESC, a.appointment_time DESC";
        return fetchAppointments(sql, patientId);
    }

    public List<Appointment> getAppointmentsByDoctor(int doctorId) {
        String sql = "SELECT a.id, a.patient_id, p.name AS patient_name, a.doctor_id, d_u.name AS doctor_name, " +
                     "a.appointment_date, a.appointment_time, a.reason, a.status " +
                     "FROM appointments a " +
                     "JOIN users p ON a.patient_id = p.id " +
                     "JOIN doctors d ON a.doctor_id = d.id " +
                     "JOIN users d_u ON d.user_id = d_u.id " +
                     "WHERE a.doctor_id = ? ORDER BY a.appointment_date DESC, a.appointment_time DESC";
        return fetchAppointments(sql, doctorId);
    }

    public boolean updateStatus(int appointmentId, String status) {
        String sql = "UPDATE appointments SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, appointmentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // A patient can cancel if they change their mind, effectively deleting or updating
    public boolean cancelAppointment(int id) {
        String sql = "DELETE FROM appointments WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
