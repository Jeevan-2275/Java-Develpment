<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.doctorapp.model.Appointment" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Appointments</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="doctor?action=add">Add Doctor</a>
    <a href="doctor?action=view">View Doctors</a>
    <a href="appointment?action=book">Book Appointment</a>
    <a href="appointment?action=view">View Appointments</a>
</div>

<div class="container">
    <div class="card">
        <h2>Appointments List</h2>

        <% String msg = request.getParameter("msg"); %>
        <% if (msg != null) { %>
            <div class="message"><%= msg %></div>
        <% } %>

        <%
            List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
            if (appointments == null || appointments.isEmpty()) {
        %>
            <p>No appointments found.</p>
        <% } else { %>
            <table class="table">
                <tr>
                    <th>ID</th>
                    <th>Patient</th>
                    <th>Doctor</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Reason</th>
                    <th>Action</th>
                </tr>
                <% for (Appointment appointment : appointments) { %>
                <tr>
                    <td><%= appointment.getId() %></td>
                    <td><%= appointment.getPatientName() %></td>
                    <td><%= appointment.getDoctorName() %></td>
                    <td><%= appointment.getAppointmentDate() %></td>
                    <td><%= appointment.getAppointmentTime() %></td>
                    <td><%= appointment.getReason() == null ? "" : appointment.getReason() %></td>
                    <td>
                        <a class="btn btn-danger"
                           href="appointment?action=delete&id=<%= appointment.getId() %>"
                           onclick="return confirm('Cancel this appointment?');">Cancel</a>
                    </td>
                </tr>
                <% } %>
            </table>
        <% } %>
    </div>
</div>
</body>
</html>
