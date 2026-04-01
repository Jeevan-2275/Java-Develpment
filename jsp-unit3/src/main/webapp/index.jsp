<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        body{
            background: linear-gradient(120deg,#667eea,#764ba2);
            min-height:100vh;
        }

        .card{
            border:none;
            border-radius:15px;
            transition:0.3s;
        }

        .card:hover{
            transform:translateY(-8px);
            box-shadow:0 15px 30px rgba(0,0,0,0.2);
        }

        .dashboard-title{
            font-weight:700;
            letter-spacing:1px;
        }

        #time{
            font-size:18px;
            font-weight:500;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark shadow">
    <div class="container-fluid">
        <span class="navbar-brand mb-0 h1">
            <i class="bi bi-speedometer2"></i> JSP Dashboard
        </span>
    </div>
</nav>

<div class="container mt-5">

    <div class="text-center text-white mb-5">
        <h1 class="dashboard-title">Welcome to JSP Application</h1>
        <p id="time">Server Time: <%= new java.util.Date() %></p>
    </div>

    <div class="row g-4">

        <!-- Manage Users -->
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-people-fill display-4 text-primary"></i>
                <h4 class="mt-3">Manage Users</h4>
                <p>View, add, update and delete users.</p>
                <a href="users" class="btn btn-primary">Open</a>
            </div>
        </div>

        <!-- Reports -->
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-bar-chart-fill display-4 text-success"></i>
                <h4 class="mt-3">Reports</h4>
                <p>Check application reports and analytics.</p>
                <button class="btn btn-success">View</button>
            </div>
        </div>

        <!-- Settings -->
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-gear-fill display-4 text-danger"></i>
                <h4 class="mt-3">Settings</h4>
                <p>Configure application preferences.</p>
                <button class="btn btn-danger">Open</button>
            </div>
        </div>

    </div>

</div>

<!-- Live Time Script -->
<script>
function updateTime(){
    const now = new Date();
    document.getElementById("time").innerHTML =
        "Local Time: " + now.toLocaleString();
}

setInterval(updateTime,1000);
</script>

</body>
</html> --%>


<%-- 
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Page</title>
</head>
<body>
<h1>Welcome  to  the JSP Class</h1>
<h2>Current Date and Time: <%= new java.util.Date() %></h2>
<p>This is a simple JSP page that displays the current date and time.</p>
<h3>Enjoy learning JSP!</h3>
<%
for(int i=1; i<=5; i++){
    out.println("<p>Line " + i + "</p>");
}
%>
<p>Line 6</p>
</body>
</html> --%>

<%-- 
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <title>JSP Example</title>
</head>
<body>
    <h1>Welcome to JSP Class 1</h1>
    <h2>Numbers 1 to 5:</h2>
    <%
        for (int i = 1; i <= 5; i++) {
    %>
        <p>Number: <%= i %></p>
    <%
        }
    %>
</body>
</html> --%>
<%-- 
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>JSP Class 1</title>
</head>
<body>

<h1>Welcome to JSP Class 1</h1>

<%
    String name = "John Doe";
    int age = 30;

    if(age < 18) {
%>
        <p><%= name %> is a minor.</p>
<%
    } else {
%>
        <p><%= name %> is an adult.</p>
<%
    }
%>

</body>
</html> --%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title> Square  Program  </title>

</head>
<body>
<h2> Enter Number: </h2>
<form method="post">
    <input type="number" name="num" required>
    <button type="submit">Calculate Square</button> 
    </form>

<%
String numstr = request.getParameter("num");
if(numstr != null){
    int num = Integer.parseInt(numstr);
    int square = num * num;
    %>
    <p> Square of <%= num %> is <%= square %> </p>

    <%
}
%>
</body>
</html>
