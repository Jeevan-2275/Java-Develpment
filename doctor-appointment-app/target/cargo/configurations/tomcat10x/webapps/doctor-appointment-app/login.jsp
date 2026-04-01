<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - CareConnect</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="background-color: #f8fafc;">
<div class="navbar">
    <div class="navbar-brand"><i class="fa-solid fa-heart-pulse"></i> CareConnect</div>
    <div>
        <a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a>
        <a href="auth?action=signup"><i class="fa-solid fa-user-plus"></i> Sign Up</a>
    </div>
</div>

<div class="container auth-card">
    <div class="card" style="padding: 40px;">
        <h2 style="text-align:center; margin-bottom:30px;"><i class="fa-solid fa-circle-user"></i> Account Login</h2>
        
        <% String error = request.getParameter("error"); String msg = request.getParameter("msg"); %>
        <% if (error != null) { %><div class="message error-msg"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div><% } %>
        <% if (msg != null) { %><div class="message"><i class="fa-solid fa-circle-check"></i> <%= msg %></div><% } %>

        <form action="auth" method="post">
            <input type="hidden" name="action" value="login">
            
            <div class="form-group">
                <label for="email"><i class="fa-solid fa-envelope"></i> Email Address</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>
            
            <div class="form-group">
                <label for="password"><i class="fa-solid fa-lock"></i> Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
            </div>
            
            <button class="btn" type="submit" style="width:100%; margin-top:15px;"><i class="fa-solid fa-right-to-bracket"></i> Login Now</button>
        </form>
        <p style="text-align:center; margin-top:20px; font-size:14px;">Don't have an account? <a href="auth?action=signup" style="color:#059669; font-weight:600;">Sign up here</a></p>
    </div>
</div>
</body>
</html>
