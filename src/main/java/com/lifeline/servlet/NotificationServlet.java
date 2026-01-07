package com.lifeline.servlet;

import com.lifeline.util.EmailUtility;
import java.io.IOException;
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
        String name = request.getParameter("name");
        String group = request.getParameter("group");

        if (email != null && name != null) {
            try {
                EmailUtility.sendEmail(email, name, group);
                response.sendRedirect(
                        "search.jsp?message=" + URLEncoder.encode("Email sent successfully to " + name, "UTF-8"));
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
