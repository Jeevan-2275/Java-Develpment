<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.doctorapp.dao.DoctorDAO" %>
<%@ page import="com.doctorapp.model.Doctor" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>CareConnect - Professional Medical Booking</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="navbar">
    <div class="navbar-brand">
        <i class="fa-solid fa-heart-pulse"></i> CareConnect
    </div>
    <div>
        <a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="doctor?action=view"><i class="fa-solid fa-user-doctor"></i> Our Doctors</a>
        
        <% if(session.getAttribute("user") != null) { %>
            <% com.doctorapp.model.User user = (com.doctorapp.model.User) session.getAttribute("user"); %>
            <% if("DOCTOR".equals(user.getRole())) { %>
                <a href="doctor?action=dashboard"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
            <% } else { %>
                <a href="appointment?action=dashboard"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
            <% } %>
            <a href="auth?action=logout"><i class="fa-solid fa-right-from-bracket"></i> Logout (<%= user.getName() %>)</a>
        <% } else { %>
            <a href="auth?action=login"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
            <a href="auth?action=signup"><i class="fa-solid fa-user-plus"></i> Sign Up</a>
        <% } %>
    </div>
</div>

<div class="container">
    <% String msg = request.getParameter("msg"); String error = request.getParameter("error"); %>
    <% if (msg != null) { %><div class="message"><i class="fa-solid fa-circle-check"></i> <%= msg %></div><% } %>
    <% if (error != null) { %><div class="message error-msg"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div><% } %>

    <div class="hero-section">
        <h1>Find Your Specialist & Book Instantly</h1>
        <p>Access high-quality healthcare effortlessly. Over 10,000+ patients trust CareConnect for their medical needs.</p>
        <br>
        <% if(session.getAttribute("user") == null) { %>
            <a href="auth?action=signup" class="btn" style="background: white; color: #059669;"><i class="fa-solid fa-stethoscope"></i> Get Started Today</a>
        <% } else { %>
            <a href="doctor?action=view" class="btn" style="background: white; color: #059669;"><i class="fa-solid fa-calendar-check"></i> Book an Appointment</a>
        <% } %>
    </div>

    <!-- Featured Doctors Mini Section built cleanly through scriptlet logic -->
    <h2><i class="fa-solid fa-star" style="color: #f59e0b;"></i> Featured Specialists</h2>
    <p style="color: #6b7280; margin-bottom: 20px;">Top-rated experts ready to provide professional medical advice.</p>
    
    <div class="doctor-grid">
        <% 
            DoctorDAO docDao = new DoctorDAO();
            List<Doctor> featured = docDao.getAllDoctors();
            int count = 0;
            for(Doctor d : featured) { 
                if(count >= 3) break; // show only 3 featured doctors
                count++;
        %>
            <div class="doctor-card">
                <img src="<%= d.getPhotoUrl() %>" alt="Doctor Photo">
                <h3>Dr. <%= d.getName() %></h3>
                <p style="color: #059669; font-weight:600; margin: 5px 0;"><%= d.getSpecialization() %></p>
                <div class="doctor-details">
                    <span class="stat-item">
                        <span class="stat-value"><i class="fa-solid fa-briefcase"></i> <%= d.getExperience() %> Yrs</span>
                    </span>
                    <span class="stat-item">
                        <span class="stat-value" style="color:#d97706;"><i class="fa-solid fa-star"></i> <%= d.getRating() %></span>
                    </span>
                </div>
                <a href="doctor?action=view" class="btn" style="width: 100%;">View Full Profile</a>
            </div>
        <% } %>
    </div>
</div>

<div style="background:#1f2937; color:#9ca3af; text-align:center; padding:30px 0; margin-top:50px;">
    <p>&copy; 2026 CareConnect Medical Systems. Your health, our priority.</p>
</div>
</body>
</html>
