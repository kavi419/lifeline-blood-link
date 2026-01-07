package com.lifeline.servlet;

import com.lifeline.model.Donor;
import com.lifeline.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        List<Donor> donorList = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM donors ORDER BY reg_date DESC";
            PreparedStatement statement = conn.prepareStatement(sql);
            ResultSet resultSet = statement.executeQuery();

            while (resultSet.next()) {
                Donor donor = new Donor();
                donor.setId(resultSet.getInt("id"));
                donor.setFullName(resultSet.getString("full_name"));
                donor.setEmail(resultSet.getString("email"));
                donor.setPhone(resultSet.getString("phone"));
                donor.setCity(resultSet.getString("city"));
                donor.setBloodGroup(resultSet.getString("blood_group"));
                donor.setRegDate(resultSet.getTimestamp("reg_date"));
                donorList.add(donor);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        Map<String, Integer> bloodGroupStats = new HashMap<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT blood_group, COUNT(*) as count FROM donors GROUP BY blood_group";
            PreparedStatement statement = conn.prepareStatement(sql);
            ResultSet resultSet = statement.executeQuery();

            while (resultSet.next()) {
                bloodGroupStats.put(resultSet.getString("blood_group"), resultSet.getInt("count"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("bloodGroupStats", bloodGroupStats);

        request.setAttribute("donorList", donorList);
        request.getRequestDispatcher("/admin_dashboard.jsp").forward(request, response);
    }
}
