package com.user;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/users/*")
public class UserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        if (pathInfo == null || pathInfo.equals("/")) {
            listAllUsers(out);
        } else if (pathInfo.equals("/add")) {
            showAddForm(out);
        } else if (pathInfo.startsWith("/edit/")) {
            int id = Integer.parseInt(pathInfo.substring(6));
            showEditForm(out, id);
        } else if (pathInfo.startsWith("/delete/")) {
            int id = Integer.parseInt(pathInfo.substring(8));
            deleteUser(id);
            response.sendRedirect(request.getContextPath() + "/users");
            return;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        if (pathInfo == null || pathInfo.equals("/") || pathInfo.equals("/add")) {
            createUser(request);
        } else if (pathInfo.startsWith("/edit/")) {
            int id = Integer.parseInt(pathInfo.substring(6));
            updateUser(request, id);
        }

        response.sendRedirect(request.getContextPath() + "/users");
    }

    private void listAllUsers(PrintWriter out) {
        out.println("<!DOCTYPE html><html><head><title>Users</title>");
        out.println("<style>table{border-collapse:collapse;width:100%}th,td{border:1px solid #ddd;padding:8px;text-align:left}th{background:#4CAF50;color:white}tr:hover{background:#f5f5f5}a{margin-right:10px}</style></head><body>");
        out.println("<h1>User Management</h1>");
        out.println("<a href='users/add'><button>Add New User</button></a><br><br>");
        out.println("<table><tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Actions</th></tr>");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM users");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("id") + "</td>");
                out.println("<td>" + rs.getString("name") + "</td>");
                out.println("<td>" + rs.getString("email") + "</td>");
                out.println("<td>" + rs.getString("phone") + "</td>");
                out.println("<td>");
                out.println("<a href='users/edit/" + rs.getInt("id") + "'>Edit</a>");
                out.println("<a href='users/delete/" + rs.getInt("id") + "' onclick=\"return confirm('Delete this user?')\">Delete</a>");
                out.println("</td></tr>");
            }
        } catch (SQLException e) {
            out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
        }

        out.println("</table></body></html>");
    }

    private void showAddForm(PrintWriter out) {
        out.println("<!DOCTYPE html><html><head><title>Add User</title></head><body>");
        out.println("<h1>Add New User</h1>");
        out.println("<form method='post' action='add'>");
        out.println("Name: <input type='text' name='name' required><br><br>");
        out.println("Email: <input type='email' name='email' required><br><br>");
        out.println("Phone: <input type='text' name='phone'><br><br>");
        out.println("<input type='submit' value='Add User'>");
        out.println(" <a href='../users'><button type='button'>Cancel</button></a>");
        out.println("</form></body></html>");
    }

    private void showEditForm(PrintWriter out, int id) {
        out.println("<!DOCTYPE html><html><head><title>Edit User</title></head><body>");
        out.println("<h1>Edit User</h1>");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE id = ?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                out.println("<form method='post' action='" + id + "'>");
                out.println("Name: <input type='text' name='name' value='" + rs.getString("name") + "' required><br><br>");
                out.println("Email: <input type='email' name='email' value='" + rs.getString("email") + "' required><br><br>");
                out.println("Phone: <input type='text' name='phone' value='" + (rs.getString("phone") != null ? rs.getString("phone") : "") + "'><br><br>");
                out.println("<input type='submit' value='Update User'>");
                out.println(" <a href='../../users'><button type='button'>Cancel</button></a>");
                out.println("</form>");
            } else {
                out.println("<p>User not found</p>");
            }
        } catch (SQLException e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
        }

        out.println("</body></html>");
    }

    private void createUser(HttpServletRequest request) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                     "INSERT INTO users (name, email, phone) VALUES (?, ?, ?)")) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void updateUser(HttpServletRequest request, int id) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                     "UPDATE users SET name = ?, email = ?, phone = ? WHERE id = ?")) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setInt(4, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void deleteUser(int id) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM users WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

