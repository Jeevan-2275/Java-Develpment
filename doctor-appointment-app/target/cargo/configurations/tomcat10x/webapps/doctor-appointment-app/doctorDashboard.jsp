<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.doctorapp.model.Appointment" %>
<%@ page import="com.doctorapp.model.Doctor" %>
<% 
   if(session.getAttribute("user") == null || !"DOCTOR".equals(((com.doctorapp.model.User)session.getAttribute("user")).getRole())) {
       response.sendRedirect("auth?action=login");
       return;
   }
   Doctor doctor = (Doctor) session.getAttribute("doctor");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Doctor Workspace - CareConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="background-color: #f8fafc;">
<div class="navbar">
    <div class="navbar-brand"><i class="fa-solid fa-heart-pulse"></i> CareConnect</div>
    <div>
        <a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="doctor?action=view"><i class="fa-solid fa-user-doctor"></i> Our Doctors</a>
        <a href="doctor?action=dashboard"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
        <a href="auth?action=logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
</div>

<div class="container">
    <% String msg = request.getParameter("msg"); %>
    <% if (msg != null) { %><div class="message"><i class="fa-solid fa-circle-check"></i> <%= msg %></div><% } %>

    <div class="card">
        <div class="dashboard-header">
            <div>
                <h2><i class="fa-solid fa-user-doctor"></i> Welcome, Dr. <%= doctor.getName() %></h2>
                <p style="color: #6b7280; margin:0;">Manage your patient appointments and schedule below.</p>
            </div>
            <img src="<%= doctor.getPhotoUrl() %>" alt="Profile" style="width:60px; height:60px; border-radius:50%; border:2px solid #059669;">
        </div>

        <%
            List<Appointment> apps = (List<Appointment>) request.getAttribute("appointments");
            int pendingCount = 0;
            int totalCount = 0;
            if (apps != null) {
                totalCount = apps.size();
                for (Appointment a : apps) {
                    if ("PENDING".equals(a.getStatus())) pendingCount++;
                }
            }
        %>

        <div class="stats-grid">
            <div class="stat-card">
                <i class="fa-solid fa-calendar-check" style="background:#e0f2fe; color:#0284c7; padding:15px; border-radius:10px;"></i>
                <div>
                    <h3 style="margin:0; font-size:24px;"><%= totalCount %></h3>
                    <p style="margin:0; color:#6b7280; font-size:14px;">Total Appointments</p>
                </div>
            </div>
            <div class="stat-card">
                <i class="fa-solid fa-clock-rotate-left" style="background:#fef3c7; color:#d97706; padding:15px; border-radius:10px;"></i>
                <div>
                    <h3 style="margin:0; font-size:24px;"><%= pendingCount %></h3>
                    <p style="margin:0; color:#6b7280; font-size:14px;">Action Required</p>
                </div>
            </div>
        </div>

        <% if (apps == null || apps.isEmpty()) { %>
            <div class="empty-state">
                <i class="fa-regular fa-calendar-xmark"></i>
                <h3>No Appointments Yet</h3>
                <p>You currently do not have any scheduled appointments.</p>
            </div>
        <% } else { %>
            <div style="overflow-x:auto;">
                <table class="table">
                    <tr>
                        <th>Patient Name</th>
                        <th>Date & Time</th>
                        <th>Reason for Visit</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    <% for (Appointment a : apps) { %>
                    <tr>
                        <td style="font-weight:600;"><i class="fa-solid fa-hospital-user" style="color:#9ca3af; margin-right:5px;"></i> <%= a.getPatientName() %></td>
                        <td>
                            <div style="color:#111827;"><i class="fa-regular fa-calendar" style="color:#059669;"></i> <%= a.getAppointmentDate() %></div>
                            <div style="color:#6b7280; font-size:13px;"><i class="fa-regular fa-clock"></i> <%= a.getAppointmentTime() %></div>
                        </td>
                        <td style="max-width:200px; color:#4b5563;"><%= a.getReason() %></td>
                        <td><span class="badge badge-<%= a.getStatus().toLowerCase() %>"><%= a.getStatus() %></span></td>
                        <td>
                            <% if ("PENDING".equals(a.getStatus())) { %>
                                <form action="doctor" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="updateStatus">
                                    <input type="hidden" name="id" value="<%= a.getId() %>">
                                    <input type="hidden" name="status" value="ACCEPTED">
                                    <button type="submit" class="btn btn-success" style="padding: 6px 12px; font-size:12px;" title="Accept"><i class="fa-solid fa-check"></i></button>
                                </form>
                                <form action="doctor" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="updateStatus">
                                    <input type="hidden" name="id" value="<%= a.getId() %>">
                                    <input type="hidden" name="status" value="REJECTED">
                                    <button type="submit" class="btn btn-danger" style="padding: 6px 12px; font-size:12px;" title="Reject"><i class="fa-solid fa-xmark"></i></button>
                                </form>
                            <% } else { %>
                                <span style="color:#9ca3af; font-size:12px;"><i class="fa-solid fa-minus"></i> No Action</span>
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
