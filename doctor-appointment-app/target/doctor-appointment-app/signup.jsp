<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - CareConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script>
        function toggleDoctorFields() {
            var role = document.getElementById("role").value;
            var doctorFields = document.getElementById("doctor-fields");
            if (role === "DOCTOR") {
                doctorFields.style.display = "block";
                document.getElementById("specialization").setAttribute("required", "true");
                document.getElementById("phone").setAttribute("required", "true");
            } else {
                doctorFields.style.display = "none";
                document.getElementById("specialization").removeAttribute("required");
                document.getElementById("phone").removeAttribute("required");
            }
        }
    </script>
</head>
<body style="background-color: #f8fafc;">
<div class="navbar">
    <div class="navbar-brand"><i class="fa-solid fa-heart-pulse"></i> CareConnect</div>
    <div>
        <a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="auth?action=login"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
    </div>
</div>

<div class="container auth-card" style="margin-top: 50px;">
    <div class="card" style="padding: 40px;">
        <h2 style="text-align:center; margin-bottom:30px;"><i class="fa-solid fa-user-plus"></i> Create an Account</h2>
        
        <% String error = request.getParameter("error"); %>
        <% if (error != null) { %><div class="message error-msg"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div><% } %>

        <form action="auth" method="post">
            <input type="hidden" name="action" value="signup">
            
            <div class="form-group">
                <label for="name"><i class="fa-solid fa-user"></i> Full Name</label>
                <input type="text" id="name" name="name" placeholder="John Doe" required>
            </div>
            
            <div class="form-group">
                <label for="email"><i class="fa-solid fa-envelope"></i> Email Address</label>
                <input type="email" id="email" name="email" placeholder="john@example.com" required>
            </div>
            
            <div class="form-group">
                <label for="password"><i class="fa-solid fa-lock"></i> Password</label>
                <input type="password" id="password" name="password" minlength="6" placeholder="Create a strong password" required>
            </div>
            
            <div class="form-group">
                <label for="role"><i class="fa-solid fa-address-card"></i> I am registering as a...</label>
                <select id="role" name="role" onchange="toggleDoctorFields()" required>
                    <option value="PATIENT">Patient (Book Appointments)</option>
                    <option value="DOCTOR">Doctor (Manage Appointments)</option>
                </select>
            </div>
            
            <div id="doctor-fields" style="display:none; padding:20px; background:#f0fdf4; border: 1px solid #10b981; border-radius:8px; margin-bottom:20px;">
                <h4 style="margin-top:0; color:#065f46;"><i class="fa-solid fa-stethoscope"></i> Doctor Credentials</h4>
                <div class="form-group">
                    <label for="specialization">Specialization</label>
                    <input type="text" id="specialization" name="specialization" placeholder="e.g., Cardiologist">
                </div>
                <div class="form-group" style="margin-bottom:0;">
                    <label for="phone">Contact Number</label>
                    <input type="text" id="phone" name="phone" placeholder="e.g., +1 555-0199">
                </div>
            </div>
            
            <button class="btn" type="submit" style="width:100%; margin-top:15px;"><i class="fa-solid fa-check"></i> Register Account</button>
        </form>
        <p style="text-align:center; margin-top:20px; font-size:14px;">Already have an account? <a href="auth?action=login" style="color:#059669; font-weight:600;">Login here</a></p>
    </div>
</div>
</body>
</html>
