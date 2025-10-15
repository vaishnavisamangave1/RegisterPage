package com.demo.beans;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String course = request.getParameter("course");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO registrations(name, course, email, gender) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, name);
            ps.setString(2, course);
            ps.setString(3, email);
            ps.setString(4, gender);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<h3>Registration Successful!</h3>");
                out.println("<p>Name: " + name + "</p>");
                out.println("<p>Course: " + course + "</p>");
                out.println("<p>Email: " + email + "</p>");
                out.println("<p>Gender: " + gender + "</p>");
            } else {
                out.println("<h3 style='color:red;'>Error saving data!</h3>");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
