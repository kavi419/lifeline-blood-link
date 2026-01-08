<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.util.Map" %>
            <%@ page import="com.lifeline.model.Donor" %>
                <% if (session==null || session.getAttribute("admin")==null) { response.sendRedirect("login.jsp");
                    return; } %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Admin Dashboard - LifeLine Blood Link</title>
                        <!-- Bootstrap 5 CSS -->
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                        <style>
                            :root {
                                --primary-red: #E63946;
                            }

                            body {
                                background-color: #F1FAEE;
                                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                            }

                            .navbar {
                                background-color: var(--primary-red);
                            }

                            .navbar-brand {
                                color: white !important;
                                font-weight: 700;
                            }

                            .card {
                                border: none;
                                border-radius: 12px;
                                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                                margin-bottom: 2rem;
                            }

                            .table thead {
                                background-color: #f8f9fa;
                            }

                            .chart-container {
                                position: relative;
                                height: 300px;
                                width: 100%;
                                max-width: 500px;
                                margin: 0 auto;
                            }
                        </style>
                    </head>

                    <body>

                        <nav class="navbar navbar-expand-lg navbar-dark mb-4">
                            <div class="container">
                                <a class="navbar-brand" href="#">Admin Dashboard</a>
                                <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                                    data-bs-target="#navbarNav">
                                    <span class="navbar-toggler-icon"></span>
                                </button>
                                <div class="collapse navbar-collapse" id="navbarNav">
                                    <ul class="navbar-nav ms-auto">
                                        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                                        <li class="nav-item"><a class="nav-link" href="search">Search Donors</a></li>
                                        <li class="nav-item"><a class="nav-link" href="index.jsp">Logout</a></li>
                                    </ul>
                                </div>
                            </div>
                        </nav>

                        <div class="container">
                            <!-- Chart Section -->
                            <div class="card p-4">
                                <h4 class="card-title text-center text-secondary mb-4">Donor Distribution</h4>
                                <div class="chart-container">
                                    <canvas id="bloodChart"></canvas>
                                </div>
                            </div>

                            <!-- Table Section -->
                            <div class="card p-4">
                                <h4 class="card-title mb-3">Registered Donors</h4>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>City</th>
                                                <th>Email</th>
                                                <th>Phone</th>
                                                <th>Group</th>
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
                                                            <%= donor.getCity() !=null ? donor.getCity() : "-" %>
                                                        </td>
                                                        <td>
                                                            <%= donor.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <%= donor.getPhone() %>
                                                        </td>
                                                        <td><span class="badge bg-secondary">
                                                                <%= donor.getBloodGroup() %>
                                                            </span></td>
                                                        <td>
                                                            <a href="delete?id=<%= donor.getId() %>"
                                                                class="btn btn-sm btn-danger"
                                                                onclick="return confirm('Delete this donor?');">Delete</a>
                                                        </td>
                                                    </tr>
                                                    <% } } else { %>
                                                        <tr>
                                                            <td colspan="7" class="text-center text-muted py-4">No
                                                                donors registered yet.</td>
                                                        </tr>
                                                        <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <% Map<String, Integer> stats = (Map<String, Integer>) request.getAttribute("bloodGroupStats");
                                String labels = "";
                                String data = "";
                                if (stats != null) {
                                for (Map.Entry<String, Integer> entry : stats.entrySet()) {
                                    labels += "'" + entry.getKey() + "',";
                                    data += entry.getValue() + ",";
                                    }
                                    }
                                    %>

                                    <script>
                                        const ctx = document.getElementById('bloodChart').getContext('2d');

                                        // Injected Data
                                        const chartLabels = [<%= labels %>];
                                        const chartData = [<%= data %>];

                                        new Chart(ctx, {
                                            type: 'doughnut',
                                            data: {
                                                labels: chartLabels,
                                                datasets: [{
                                                    data: chartData,
                                                    backgroundColor: [
                                                        '#E63946', '#457B9D', '#1D3557', '#A8DADC',
                                                        '#F4A261', '#2A9D8F', '#E9C46A', '#264653'
                                                    ],
                                                    borderWidth: 0
                                                }]
                                            },
                                            options: {
                                                responsive: true,
                                                maintainAspectRatio: false,
                                                plugins: {
                                                    legend: { position: 'right' }
                                                }
                                            }
                                        });
                                    </script>

                                    <script
                                        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                    </body>

                    </html>