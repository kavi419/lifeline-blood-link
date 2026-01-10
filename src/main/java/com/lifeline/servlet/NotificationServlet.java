package com.lifeline.servlet;

import com.lifeline.util.DBConnection;
import com.lifeline.util.EmailUtility;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.net.URLEncoder;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/notify")
public class NotificationServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");

        if (email != null && !email.trim().isEmpty()) {
            try (Connection conn = DBConnection.getConnection()) {
                String sql = "SELECT full_name FROM donors WHERE email = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, email);
                    try (ResultSet rs = stmt.executeQuery()) {
                        if (rs.next()) {
                            String name = rs.getString("full_name");
                            EmailUtility.sendEmail(email, name);
                            response.sendRedirect(
                                    "search.jsp?message="
                                            + URLEncoder.encode("Email sent successfully to " + name, "UTF-8"));
                        } else {
                            response.sendRedirect(
                                    "search.jsp?message=" + URLEncoder.encode("Donor not found", "UTF-8"));
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect(
                        "search.jsp?message=" + URLEncoder.encode("Error sending email: Check server logs", "UTF-8"));
            }
        } else {
            response.sendRedirect("search.jsp?message=" + URLEncoder.encode("Invalid donor details", "UTF-8"));
        }
    }
}
