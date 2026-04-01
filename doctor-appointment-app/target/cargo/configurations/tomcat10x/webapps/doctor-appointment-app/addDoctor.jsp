<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Doctor</title>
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
        <h2>Add Doctor</h2>
        <form action="doctor" method="post">
            <input type="hidden" name="action" value="add">

            <div class="form-group">
                <label for="name">Doctor Name</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="specialization">Specialization</label>
                <input type="text" id="specialization" name="specialization" required>
            </div>

            <div class="form-group">
                <label for="phone">Phone</label>
                <input type="text" id="phone" name="phone" required>
            </div>

            <button class="btn" type="submit">Save Doctor</button>
        </form>
    </div>
</div>
</body>
</html>
