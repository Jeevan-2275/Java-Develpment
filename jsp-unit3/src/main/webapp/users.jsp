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
</html>