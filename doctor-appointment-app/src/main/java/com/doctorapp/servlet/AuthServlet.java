package com.doctorapp.servlet;

import com.doctorapp.dao.DoctorDAO;
import com.doctorapp.dao.UserDAO;
import com.doctorapp.model.Doctor;
import com.doctorapp.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class AuthServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if ("signup".equals(action)) {
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        } else if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("index.jsp?msg=Logged out successfully");
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("signup".equals(action)) {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");

            User u = new User(0, name, email, password, role);
            int userId = userDAO.registerUser(u);

            if (userId > 0) {
                // If a doctor registered, insert their doctor record
                if ("DOCTOR".equals(role)) {
                    Doctor d = new Doctor();
                    d.setUserId(userId);
                    d.setSpecialization(request.getParameter("specialization"));
                    d.setPhone(request.getParameter("phone"));
                    d.setPhotoUrl("default-doctor.png");
                    doctorDAO.addDoctor(d);
                }
                response.sendRedirect("auth?action=login&msg=Signup successful, please login");
            } else {
                response.sendRedirect("auth?action=signup&error=Signup failed. Email might be in use.");
            }
        } else if ("login".equals(action)) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            User user = userDAO.loginUser(email, password);
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user); // store user in session
                
                if ("DOCTOR".equals(user.getRole())) {
                    // pre-fetch doctor info and store in session for quick access
                    Doctor doctor = doctorDAO.getDoctorByUserId(user.getId());
                    if (doctor != null) {
                        session.setAttribute("doctor", doctor);
                    }
                    response.sendRedirect("doctorDashboard.jsp");
                } else {
                    response.sendRedirect("patientDashboard.jsp");
                }
            } else {
                response.sendRedirect("auth?action=login&error=Invalid email or password");
            }
        }
    }
}
