<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.doctorapp.model.Doctor" %>
<!DOCTYPE html>
<html>
<head>
    <title>Our Doctors - CareConnect</title>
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
            <a href="auth?action=logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        <% } else { %>
            <a href="auth?action=login"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
        <% } %>
    </div>
</div>

<div class="container">
    <h2><i class="fa-solid fa-user-doctor"></i> Our Medical Specialists</h2>
    <p style="color: #6b7280;">Browse our comprehensive network of highly experienced specialists and book an appointment with ease.</p>
    
    <div class="doctor-grid" style="margin-top: 30px;">
        <%
            List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
            if (doctors != null && !doctors.isEmpty()) {
                for (Doctor d : doctors) {
        %>
            <div class="doctor-card">
                <img src="<%= d.getPhotoUrl() %>" alt="Doctor Photo">
                <h3>Dr. <%= d.getName() %></h3>
                <p style="color: #059669; font-weight:600; margin: 5px 0;"><%= d.getSpecialization() %></p>
                <p style="font-size: 14px; margin-bottom: 10px; color:#4b5563;"><i class="fa-solid fa-phone"></i> <%= d.getPhone() %></p>
                
                <div class="doctor-details">
                    <span class="stat-item">
                        <span class="stat-value"><i class="fa-solid fa-briefcase"></i> <%= d.getExperience() %> Yrs</span>
                        <span class="stat-label">Experience</span>
                    </span>
                    <span class="stat-item">
                        <span class="stat-value" style="color:#d97706;"><i class="fa-solid fa-star"></i> <%= d.getRating() %></span>
                        <span class="stat-label">Rating</span>
                    </span>
                </div>
                
                <% if(session.getAttribute("user") != null && "PATIENT".equals(((com.doctorapp.model.User)session.getAttribute("user")).getRole())) { %>
                    <a href="appointment?action=book&doctorId=<%= d.getId() %>" class="btn" style="width: 100%;"><i class="fa-solid fa-calendar-plus"></i> Book Appointment</a>
                <% } else if(session.getAttribute("user") == null) { %>
                    <a href="auth?action=login" class="btn" style="width: 100%; background:#6b7280;"><i class="fa-solid fa-lock"></i> Login to Book</a>
                <% } else { %>
                    <div class="btn" style="width: 100%; background:#d1d5db; cursor:not-allowed;"><i class="fa-solid fa-ban"></i> Patients Only</div>
                <% } %>
            </div>
        <% 
                }
            } else { 
        %>
            <div class="empty-state card" style="grid-column: 1 / -1;">
                <i class="fa-solid fa-stethoscope"></i>
                <h3>No Doctors Available</h3>
                <p>We couldn't find any medical specialists at this time. Check back later.</p>
            </div>
        <% } %>
    </div>
</div>
</body>
</html>
