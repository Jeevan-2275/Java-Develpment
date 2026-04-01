<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="com.user.Student" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        String escaped = value;
        escaped = escaped.replace("&", "&amp;");
        escaped = escaped.replace("<", "&lt;");
        escaped = escaped.replace(">", "&gt;");
        escaped = escaped.replace("\"", "&quot;");
        return escaped;
    }

    private String formatNumber(int value) {
        return value == 0 ? "" : String.valueOf(value);
    }
%>
<%
Student student = (Student) request.getAttribute("student");
String status = (String) request.getAttribute("status");
String message = (String) request.getAttribute("message");
boolean hasStudent = student != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Record Manager</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            margin: 0;
            background: #f4f7fb;
            color: #1f2933;
        }

        .page {
            max-width: 1100px;
            margin: 0 auto;
            padding: 32px 20px 48px;
        }

        .header {
            margin-bottom: 24px;
        }

        .header h1 {
            margin: 0 0 8px;
            font-size: 34px;
        }

        .header p {
            margin: 0;
            color: #52606d;
        }

        .message {
            padding: 12px 14px;
            border-radius: 10px;
            margin-bottom: 18px;
            font-weight: 600;
        }

        .message.success {
            background: #d9fbe5;
            color: #166534;
        }

        .layout {
            display: grid;
            grid-template-columns: 1.15fr 0.85fr;
            gap: 20px;
        }

        .card {
            background: #ffffff;
            border-radius: 16px;
            padding: 22px;
            box-shadow: 0 14px 40px rgba(15, 23, 42, 0.08);
        }

        .card h2 {
            margin: 0 0 18px;
            font-size: 22px;
        }

        .grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 14px;
            font-weight: 600;
            color: #334e68;
        }

        input,
        textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd2d9;
            border-radius: 10px;
            box-sizing: border-box;
            font-size: 14px;
        }

        textarea {
            min-height: 88px;
            resize: vertical;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 18px;
        }

        button {
            border: 0;
            border-radius: 10px;
            padding: 11px 16px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
        }

        .primary {
            background: #1565c0;
            color: #ffffff;
        }

        .secondary {
            background: #0f766e;
            color: #ffffff;
        }

        .danger {
            background: #b42318;
            color: #ffffff;
        }

        .muted {
            color: #52606d;
            margin: 0 0 18px;
        }

        .details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .detail {
            background: #f8fafc;
            border-radius: 12px;
            padding: 12px;
        }

        .detail strong {
            display: block;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #829ab1;
            margin-bottom: 5px;
        }

        .detail span {
            font-size: 15px;
            font-weight: 600;
        }

        .empty {
            background: #fff7ed;
            color: #9a3412;
            padding: 14px;
            border-radius: 12px;
        }

        .api {
            margin-top: 18px;
            padding-top: 16px;
            border-top: 1px solid #e5e7eb;
        }

        .api code {
            display: block;
            margin-top: 6px;
            padding: 10px 12px;
            background: #111827;
            color: #f9fafb;
            border-radius: 10px;
            overflow-x: auto;
        }

        @media (max-width: 860px) {
            .layout,
            .grid,
            .details {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="page">
        <div class="header">
            <h1>Student Record Manager</h1>
            <p>Create, fetch, update, and delete one student record using GET, POST, PUT, and DELETE request handling.</p>
        </div>

        <% if (message != null && message.length() > 0) { %>
            <div class="message <%= escapeHtml(status) %>"><%= escapeHtml(message) %></div>
        <% } %>

        <div class="layout">
            <div class="card">
                <h2>Student Form</h2>
                <p class="muted">Fields include name, age, class, academic year, marks, course, email, and address.</p>

                <form method="post" action="<%= request.getContextPath() %>/student">
                    <input type="hidden" id="methodOverride" name="_method" value="">
                    <div class="grid">
                        <div class="field">
                            <label for="name">Name</label>
                            <input id="name" name="name" type="text" value="<%= hasStudent ? escapeHtml(student.getName()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="age">Age</label>
                            <input id="age" name="age" type="number" min="1" value="<%= hasStudent ? formatNumber(student.getAge()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="className">Class</label>
                            <input id="className" name="className" type="text" value="<%= hasStudent ? escapeHtml(student.getClassName()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="academicYear">Academic Year</label>
                            <input id="academicYear" name="academicYear" type="text" value="<%= hasStudent ? escapeHtml(student.getAcademicYear()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="rollNumber">Roll Number</label>
                            <input id="rollNumber" name="rollNumber" type="number" min="1" value="<%= hasStudent ? formatNumber(student.getRollNumber()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="course">Course</label>
                            <input id="course" name="course" type="text" value="<%= hasStudent ? escapeHtml(student.getCourse()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="mathMarks">Math Marks</label>
                            <input id="mathMarks" name="mathMarks" type="number" min="0" value="<%= hasStudent ? formatNumber(student.getMathMarks()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="scienceMarks">Science Marks</label>
                            <input id="scienceMarks" name="scienceMarks" type="number" min="0" value="<%= hasStudent ? formatNumber(student.getScienceMarks()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="englishMarks">English Marks</label>
                            <input id="englishMarks" name="englishMarks" type="number" min="0" value="<%= hasStudent ? formatNumber(student.getEnglishMarks()) : "" %>" required>
                        </div>
                        <div class="field">
                            <label for="email">Email</label>
                            <input id="email" name="email" type="email" value="<%= hasStudent ? escapeHtml(student.getEmail()) : "" %>">
                        </div>
                        <div class="field full">
                            <label for="address">Address</label>
                            <textarea id="address" name="address"><%= hasStudent ? escapeHtml(student.getAddress()) : "" %></textarea>
                        </div>
                    </div>

                    <div class="actions">
                        <button class="primary" type="submit" onclick="document.getElementById('methodOverride').value='';">POST Create Student</button>
                        <button class="secondary" type="submit" onclick="document.getElementById('methodOverride').value='PUT';" <%= hasStudent ? "" : "disabled" %>>PUT Update Current Student</button>
                    </div>
                </form>

                <form method="post" action="<%= request.getContextPath() %>/student">
                    <input type="hidden" name="_method" value="DELETE">
                    <div class="actions">
                        <button class="danger" type="submit" <%= hasStudent ? "" : "disabled" %>>DELETE Student</button>
                    </div>
                </form>
            </div>

            <div class="card">
                <h2>Fetched Student Data</h2>
                <% if (hasStudent) { %>
                    <div class="details">
                        <div class="detail"><strong>Name</strong><span><%= escapeHtml(student.getName()) %></span></div>
                        <div class="detail"><strong>Age</strong><span><%= student.getAge() %></span></div>
                        <div class="detail"><strong>Class</strong><span><%= escapeHtml(student.getClassName()) %></span></div>
                        <div class="detail"><strong>Academic Year</strong><span><%= escapeHtml(student.getAcademicYear()) %></span></div>
                        <div class="detail"><strong>Roll Number</strong><span><%= student.getRollNumber() %></span></div>
                        <div class="detail"><strong>Course</strong><span><%= escapeHtml(student.getCourse()) %></span></div>
                        <div class="detail"><strong>Math Marks</strong><span><%= student.getMathMarks() %></span></div>
                        <div class="detail"><strong>Science Marks</strong><span><%= student.getScienceMarks() %></span></div>
                        <div class="detail"><strong>English Marks</strong><span><%= student.getEnglishMarks() %></span></div>
                        <div class="detail"><strong>Total Marks</strong><span><%= student.getTotalMarks() %></span></div>
                        <div class="detail"><strong>Average Marks</strong><span><%= String.format("%.2f", student.getAverageMarks()) %></span></div>
                        <div class="detail"><strong>Email</strong><span><%= escapeHtml(student.getEmail()) %></span></div>
                        <div class="detail" style="grid-column: 1 / -1;"><strong>Address</strong><span><%= escapeHtml(student.getAddress()) %></span></div>
                    </div>
                <% } else { %>
                    <div class="empty">No student record saved yet. Use POST to create one, then GET fetches and shows it here.</div>
                <% } %>

                <div class="api">
                    <strong>Supported requests</strong>
                    <code>GET    /students/student</code>
                    <code>POST   /students/student</code>
                    <code>PUT    /students/student</code>
                    <code>DELETE /students/student</code>
                </div>
            </div>
        </div>
    </div>
</body>
</html>