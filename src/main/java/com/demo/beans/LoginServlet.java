package com.demo.beans;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import com.demo.beans.DBConnection;
import java.sql.*;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM users WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ Login successful — show popup and redirect
                out.println("<script type='text/javascript'>");
                out.println("alert('Login Successful!');");
                out.println("window.location='register.jsp';"); // redirect to register.jsp
                out.println("</script>");
            } else {
                // ❌ Invalid credentials — show popup and go back
                out.println("<script type='text/javascript'>");
                out.println("alert('Invalid Username or Password!');");
                out.println("window.location='login.jsp';"); // go back to login
                out.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}
