package com.doctorapp.servlet;

import com.doctorapp.dao.AppointmentDAO;
import com.doctorapp.dao.DoctorDAO;
import com.doctorapp.model.Appointment;
import com.doctorapp.model.Doctor;
import com.doctorapp.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

public class DoctorServlet extends HttpServlet {
    private final DoctorDAO doctorDAO = new DoctorDAO();
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        // Anyone can view the list of doctors
        if (action == null || action.equals("view")) {
            List<Doctor> doctors = doctorDAO.getAllDoctors();
            request.setAttribute("doctors", doctors);
            request.getRequestDispatcher("viewDoctors.jsp").forward(request, response);
            return;
        }

        // Only doctors can view their dashboard
        if ("dashboard".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("user") == null) {
                response.sendRedirect("auth?action=login&error=Please login first");
                return;
            }
            User user = (User) session.getAttribute("user");
            if (!"DOCTOR".equals(user.getRole())) {
                response.sendRedirect("index.jsp?error=Unauthorized access");
                return;
            }

            Doctor doctor = (Doctor) session.getAttribute("doctor");
            List<Appointment> apps = appointmentDAO.getAppointmentsByDoctor(doctor.getId());
            request.setAttribute("appointments", apps);
            request.getRequestDispatcher("doctorDashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            int apptId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status"); // ACCEPTED or REJECTED
            appointmentDAO.updateStatus(apptId, status);
            response.sendRedirect("doctor?action=dashboard&msg=Appointment " + status);
        }
    }
}
