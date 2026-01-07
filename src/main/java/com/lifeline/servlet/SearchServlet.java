package com.lifeline.servlet;

import com.lifeline.model.Donor;
import com.lifeline.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bloodGroup = request.getParameter("bloodGroup");
        List<Donor> donorList = new ArrayList<>();

        if (bloodGroup != null && !bloodGroup.isEmpty()) {
            try (Connection conn = DBConnection.getConnection()) {
                String sql = "SELECT * FROM donors WHERE blood_group = ?";
                PreparedStatement statement = conn.prepareStatement(sql);
                statement.setString(1, bloodGroup);
                ResultSet resultSet = statement.executeQuery();

                while (resultSet.next()) {
                    Donor donor = new Donor();
                    donor.setId(resultSet.getInt("id"));
                    donor.setFullName(resultSet.getString("full_name"));
                    donor.setEmail(resultSet.getString("email"));
                    donor.setPhone(resultSet.getString("phone"));
                    donor.setBloodGroup(resultSet.getString("blood_group"));
                    donor.setRegDate(resultSet.getTimestamp("reg_date"));
                    donorList.add(donor);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        request.setAttribute("donorList", donorList);
        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}
