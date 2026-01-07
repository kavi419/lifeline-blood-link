<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.lifeline.model.Donor" %>
            <% if (session==null || session.getAttribute("admin")==null) { response.sendRedirect("login.jsp"); return; }
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Admin Dashboard - LifeLine Blood Link</title>
                    <style>
                        :root {
                            --primary-red: #E63946;
                            --secondary-white: #F1FAEE;
                            --accent-blue: #457B9D;
                            --dark-text: #1D3557;
                        }

                        body {
                            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                            margin: 0;
                            padding: 0;
                            background-color: var(--secondary-white);
                            color: var(--dark-text);
                        }

                        header {
                            background-color: var(--primary-red);
                            color: white;
                            padding: 1rem 0;
                            display: flex;
                            justify-content: space-between;
                            align-items: center;
                            padding: 1rem 2rem;
                            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                        }

                        header h1 {
                            margin: 0;
                            font-size: 1.5rem;
                        }

                        .logout-btn {
                            color: white;
                            text-decoration: none;
                            border: 1px solid white;
                            padding: 0.5rem 1rem;
                            border-radius: 4px;
                            font-weight: 600;
                            transition: background 0.3s;
                        }

                        .logout-btn:hover {
                            background: white;
                            color: var(--primary-red);
                        }

                        .container {
                            max-width: 1200px;
                            margin: 2rem auto;
                            padding: 0 1rem;
                        }

                        .dashboard-card {
                            background: white;
                            padding: 2rem;
                            border-radius: 12px;
                            box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                        }

                        h2 {
                            border-bottom: 2px solid #eee;
                            padding-bottom: 0.5rem;
                            margin-top: 0;
                        }

                        table {
                            width: 100%;
                            border-collapse: collapse;
                            margin-top: 1.5rem;
                        }

                        th,
                        td {
                            text-align: left;
                            padding: 1rem;
                            border-bottom: 1px solid #eee;
                        }

                        th {
                            background-color: #f8f9fa;
                            color: var(--dark-text);
                            font-weight: 700;
                        }

                        tr:hover {
                            background-color: #f1f1f1;
                        }

                        .delete-btn {
                            background-color: #d32f2f;
                            color: white;
                            padding: 0.5rem 1rem;
                            text-decoration: none;
                            border-radius: 4px;
                            font-size: 0.9rem;
                            font-weight: 600;
                        }

                        .delete-btn:hover {
                            background-color: #b71c1c;
                        }
                    </style>
                </head>

                <body>

                    <header>
                        <h1>Admin Dashboard</h1>
                        <a href="../index.jsp" class="logout-btn">Logout</a>
                    </header>

                    <div class="container">
                        <div class="dashboard-card">
                            <h2>Registered Donors</h2>
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Full Name</th>
                                        <th>Email</th>
                                        <th>Phone</th>
                                        <th>Blood Group</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
                                            if (donorList != null && !donorList.isEmpty()) {
                                            for (Donor donor : donorList) {
                                            %>
                                            <tr>
                                                <td>
                                                    <%= donor.getId() %>
                                                </td>
                                                <td>
                                                    <%= donor.getFullName() %>
                                                </td>
                                                <td>
                                                    <%= donor.getEmail() %>
                                                </td>
                                                <td>
                                                    <%= donor.getPhone() %>
                                                </td>
                                                <td>
                                                    <%= donor.getBloodGroup() %>
                                                </td>
                                                <td>
                                                    <a href="delete?id=<%= donor.getId() %>" class="delete-btn"
                                                        onclick="return confirm('Are you sure you want to delete this donor?');">Delete</a>
                                                </td>
                                            </tr>
                                            <% } } else { %>
                                                <tr>
                                                    <td colspan="6" style="text-align: center;">No donors registered
                                                        yet.</td>
                                                </tr>
                                                <% } %>
                                </tbody>
                            </table>
                        </div>
                    </div>

                </body>

                </html>