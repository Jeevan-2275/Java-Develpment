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

public class AppointmentServlet extends HttpServlet {
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final DoctorDAO doctorDAO = new DoctorDAO();

    private boolean checkPatient(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("auth?action=login&error=Please login to access appointments");
            return false;
        }
        User user = (User) session.getAttribute("user");
        if (!"PATIENT".equals(user.getRole())) {
            response.sendRedirect("index.jsp?error=Only patients can access this feature");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("dashboard")) {
            if (!checkPatient(request, response)) return;
            User user = (User) request.getSession().getAttribute("user");
            List<Appointment> apps = appointmentDAO.getAppointmentsByPatient(user.getId());
            request.setAttribute("appointments", apps);
            request.getRequestDispatcher("patientDashboard.jsp").forward(request, response);
            return;
        }

        if (action.equals("book")) {
            if (!checkPatient(request, response)) return;
            List<Doctor> doctors = doctorDAO.getAllDoctors();
            request.setAttribute("doctors", doctors);
            request.getRequestDispatcher("bookAppointment.jsp").forward(request, response);
            return;
        }

        if (action.equals("cancel")) {
            if (!checkPatient(request, response)) return;
            int id = Integer.parseInt(request.getParameter("id"));
            appointmentDAO.cancelAppointment(id);
            response.sendRedirect("appointment?action=dashboard&msg=Appointment cancelled");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String action = request.getParameter("action");

        if ("book".equals(action)) {
            if (!checkPatient(request, response)) return;
            User user = (User) request.getSession().getAttribute("user");

            Appointment appt = new Appointment();
            appt.setPatientId(user.getId());
            appt.setDoctorId(Integer.parseInt(request.getParameter("doctorId")));
            appt.setAppointmentDate(request.getParameter("appointmentDate"));
            appt.setAppointmentTime(request.getParameter("appointmentTime"));
            appt.setReason(request.getParameter("reason"));

            boolean isBooked = appointmentDAO.bookAppointment(appt);
            if (isBooked) {
                response.sendRedirect("appointment?action=dashboard&msg=Appointment booked successfully! Wait for doctor approval.");
            } else {
                response.sendRedirect("appointment?action=dashboard&error=Failed to book appointment");
            }
        }
    }
}
