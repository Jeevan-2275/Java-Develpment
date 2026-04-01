<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.doctorapp.model.Doctor" %>
<% 
   if(session.getAttribute("user") == null || !"PATIENT".equals(((com.doctorapp.model.User)session.getAttribute("user")).getRole())) {
       response.sendRedirect("auth?action=login&error=Please login as a patient to book appointments");
       return;
   }
   String preselectedDoctorId = request.getParameter("doctorId");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment - CareConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="background-color: #f8fafc;">
<div class="navbar">
    <div class="navbar-brand"><i class="fa-solid fa-heart-pulse"></i> CareConnect</div>
    <div>
        <a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="doctor?action=view"><i class="fa-solid fa-user-doctor"></i> Our Doctors</a>
        <a href="appointment?action=dashboard"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
        <a href="auth?action=logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
</div>

<div class="container auth-card" style="max-width: 600px; margin-top:40px;">
    <div class="card" style="padding: 40px;">
        <h2 style="text-align:center; margin-bottom:10px;"><i class="fa-solid fa-calendar-plus"></i> Request Appointment</h2>
        <p style="text-align:center; color:#6b7280; margin-bottom:30px;">Select your preferred specialist and exact timing.</p>

        <%
            List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
            if (doctors == null || doctors.isEmpty()) {
        %>
            <div class="empty-state">
                <i class="fa-solid fa-user-injured"></i>
                <h3>No Specialists Available</h3>
                <p>Please check back later when specialists have registered.</p>
            </div>
        <% } else { %>
            <form action="appointment" method="post">
                <input type="hidden" name="action" value="book">

                <div class="form-group">
                    <label for="doctorId"><i class="fa-solid fa-user-doctor"></i> Select Specialist</label>
                    <div style="position:relative;">
                        <select id="doctorId" name="doctorId" required style="appearance:none; padding-right:40px;">
                            <option value="">-- Choose a Specialist --</option>
                            <% for (Doctor doctor : doctors) { 
                                 String selected = (preselectedDoctorId != null && preselectedDoctorId.equals(String.valueOf(doctor.getId()))) ? "selected" : "";
                            %>
                                <option value="<%= doctor.getId() %>" <%= selected %>>
                                    Dr. <%= doctor.getName() %> - <%= doctor.getSpecialization() %>
                                </option>
                            <% } %>
                        </select>
                        <i class="fa-solid fa-chevron-down" style="position:absolute; right:15px; top:15px; color:#6b7280; pointer-events:none;"></i>
                    </div>
                </div>

                <div style="display:flex; gap:20px;">
                    <div class="form-group" style="flex:1;">
                        <label for="appointmentDate"><i class="fa-regular fa-calendar-days"></i> Desired Date</label>
                        <input type="date" id="appointmentDate" name="appointmentDate" required>
                    </div>

                    <div class="form-group" style="flex:1;">
                        <label for="appointmentTime"><i class="fa-regular fa-clock"></i> Preferred Time</label>
                        <input type="time" id="appointmentTime" name="appointmentTime" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="reason"><i class="fa-solid fa-clipboard-list"></i> Reason for Visit</label>
                    <textarea id="reason" name="reason" placeholder="Briefly describe your symptoms or reason for visit..." rows="4" required></textarea>
                </div>

                <button class="btn" type="submit" style="width:100%; margin-top:10px;"><i class="fa-solid fa-check"></i> Confirm Booking Request</button>
            </form>
        <% } %>
    </div>
</div>
</body>
</html>
