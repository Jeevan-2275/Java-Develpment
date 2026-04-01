<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.doctorapp.model.Appointment" %>
<% 
   if(session.getAttribute("user") == null || !"PATIENT".equals(((com.doctorapp.model.User)session.getAttribute("user")).getRole())) {
       response.sendRedirect("auth?action=login");
       return;
   }
   com.doctorapp.model.User user = (com.doctorapp.model.User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Portal - CareConnect</title>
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

<div class="container">
    <% String msg = request.getParameter("msg"); String error = request.getParameter("error"); %>
    <% if (msg != null) { %><div class="message"><i class="fa-solid fa-circle-check"></i> <%= msg %></div><% } %>
    <% if (error != null) { %><div class="message error-msg"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div><% } %>

    <div class="card">
        <div class="dashboard-header">
            <div>
                <h2><i class="fa-solid fa-user"></i> Welcome, <%= user.getName() %></h2>
                <p style="color: #6b7280; margin:0;">Review your upcoming appointments and healthcare history.</p>
            </div>
            <a href="doctor?action=view" class="btn"><i class="fa-solid fa-plus"></i> New Appointment</a>
        </div>
        
        <%
            List<Appointment> apps = (List<Appointment>) request.getAttribute("appointments");
            int approvedCount = 0;
            if (apps != null) {
                for (Appointment a : apps) {
                    if ("ACCEPTED".equals(a.getStatus())) approvedCount++;
                }
            }
        %>

        <div class="stats-grid">
            <div class="stat-card">
                <i class="fa-solid fa-file-medical" style="background:#d1fae5; color:#059669; padding:15px; border-radius:10px;"></i>
                <div>
                    <h3 style="margin:0; font-size:24px;"><%= apps == null ? 0 : apps.size() %></h3>
                    <p style="margin:0; color:#6b7280; font-size:14px;">Total Bookings</p>
                </div>
            </div>
            <div class="stat-card">
                <i class="fa-regular fa-calendar-check" style="background:#e0e7ff; color:#4f46e5; padding:15px; border-radius:10px;"></i>
                <div>
                    <h3 style="margin:0; font-size:24px;"><%= approvedCount %></h3>
                    <p style="margin:0; color:#6b7280; font-size:14px;">Approved Visits</p>
                </div>
            </div>
        </div>

        <% if (apps == null || apps.isEmpty()) { %>
            <div class="empty-state">
                <i class="fa-solid fa-clipboard-user"></i>
                <h3>No Appointments Booked</h3>
                <p>You haven't booked any appointments yet. Head over to our doctors list to schedule one!</p>
                <a href="doctor?action=view" class="btn" style="margin-top:15px;">Find a Doctor</a>
            </div>
        <% } else { %>
            <div style="overflow-x:auto;">
                <table class="table">
                    <tr>
                        <th>Specialist Details</th>
                        <th>Schedule</th>
                        <th>Reason for Visit</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    <% for (Appointment a : apps) { %>
                    <tr>
                        <td style="font-weight:600;"><i class="fa-solid fa-user-doctor" style="color:#9ca3af; margin-right:5px;"></i> Dr. <%= a.getDoctorName() %></td>
                        <td>
                            <div style="color:#111827;"><i class="fa-regular fa-calendar" style="color:#059669;"></i> <%= a.getAppointmentDate() %></div>
                            <div style="color:#6b7280; font-size:13px;"><i class="fa-regular fa-clock"></i> <%= a.getAppointmentTime() %></div>
                        </td>
                        <td style="max-width:200px; color:#4b5563;"><%= a.getReason() %></td>
                        <td><span class="badge badge-<%= a.getStatus().toLowerCase() %>"><%= a.getStatus() %></span></td>
                        <td>
                            <% if(!"REJECTED".equals(a.getStatus())) { %>
                            <a href="appointment?action=cancel&id=<%= a.getId() %>" class="btn btn-danger" style="padding: 6px 12px; font-size:12px;" onclick="return confirm('Cancel this appointment?');"><i class="fa-solid fa-ban"></i> Cancel</a>
                            <% } else { %>
                            <span style="color:#9ca3af; font-size:12px;">Cancelled</span>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </table>
            </div>
        <% } %>
    </div>
</div>
</body>
</html>
