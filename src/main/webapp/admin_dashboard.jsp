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
                        <!-- Google Fonts -->
                        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
                            rel="stylesheet">
                        <!-- Bootstrap Icons -->
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css"
                            rel="stylesheet">
                        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                        <style>
                            :root {
                                --primary-red: #E63946;
                                --secondary-blue: #1D3557;
                                --light-bg: #F1FAEE;
                                --text-dark: #1D3557;
                                --text-light: #6c757d;
                                --card-bg: #ffffff;
                                --navbar-bg: rgba(255, 255, 255, 0.95);
                            }

                            [data-theme="dark"] {
                                --primary-red: #E63946;
                                --secondary-blue: #38bdf8;
                                --light-bg: #121212;
                                --text-dark: #E0E0E0;
                                --text-light: #B0B0B0;
                                --card-bg: #1E1E2F;
                                --navbar-bg: rgba(30, 30, 47, 0.95);
                            }

                            body {
                                font-family: 'Poppins', sans-serif;
                                background-color: var(--light-bg);
                                color: var(--text-dark);
                                padding-top: 70px;
                                transition: background-color 0.3s ease, color 0.3s ease;
                            }

                            .navbar {
                                background-color: var(--navbar-bg);
                                backdrop-filter: blur(10px);
                                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                                transition: background-color 0.3s ease;
                            }

                            .navbar-brand {
                                color: var(--primary-red) !important;
                                font-weight: 700;
                                font-size: 1.5rem;
                            }

                            .nav-link {
                                color: var(--text-dark) !important;
                                font-weight: 500;
                                position: relative;
                                margin: 0 10px;
                                transition: color 0.3s ease;
                            }

                            .nav-link:hover {
                                color: var(--primary-red) !important;
                            }

                            .nav-link::after {
                                content: '';
                                position: absolute;
                                width: 0;
                                height: 2px;
                                bottom: 0;
                                left: 0;
                                background-color: var(--primary-red);
                                transition: width 0.3s ease;
                            }

                            .nav-link:hover::after {
                                width: 100%;
                            }

                            .dashboard-card {
                                background: var(--card-bg);
                                border-radius: 15px;
                                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
                                padding: 2rem;
                                margin-bottom: 2rem;
                                border-top: 4px solid var(--primary-red);
                                animation: fadeIn 0.6s ease-out;
                                transition: background-color 0.3s ease;
                            }

                            [data-theme="dark"] .dashboard-card {
                                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                            }

                            .chart-container {
                                position: relative;
                                height: 350px;
                                width: 100%;
                                max-width: 600px;
                                margin: 0 auto;
                            }

                            .dark-mode-toggle {
                                background: none;
                                border: 2px solid var(--text-dark);
                                color: var(--text-dark);
                                border-radius: 50%;
                                width: 40px;
                                height: 40px;
                                display: flex;
                                align-items: center;
                                justify-content: center;
                                cursor: pointer;
                                transition: all 0.3s ease;
                                margin-left: 10px;
                            }

                            .dark-mode-toggle:hover {
                                background-color: var(--primary-red);
                                border-color: var(--primary-red);
                                color: white;
                                transform: rotate(180deg);
                            }

                            .table-responsive {
                                border-radius: 12px;
                                overflow: hidden;
                            }

                            .table {
                                margin-bottom: 0;
                                color: var(--text-dark);
                            }

                            [data-theme="dark"] .table {
                                color: var(--text-dark);
                            }

                            [data-theme="dark"] .table tbody tr {
                                background-color: var(--card-bg);
                            }

                            [data-theme="dark"] .table tbody tr:hover {
                                background-color: rgba(56, 189, 248, 0.1);
                            }

                            [data-theme="dark"] .table tbody tr {
                                border-bottom: 1px solid #333;
                            }

                            .table thead {
                                background: linear-gradient(135deg, var(--secondary-blue), #0f1f35);
                                color: white;
                            }

                            .table thead th {
                                border: none;
                                padding: 1rem;
                                font-weight: 600;
                            }

                            .table tbody tr {
                                transition: all 0.3s ease;
                                border-bottom: 1px solid #f0f0f0;
                            }

                            .table tbody tr:hover {
                                background-color: #f8f9fa;
                                transform: scale(1.01);
                                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
                            }

                            .table tbody td {
                                padding: 1rem;
                                vertical-align: middle;
                            }

                            .badge {
                                padding: 6px 12px;
                                border-radius: 20px;
                                font-weight: 500;
                            }

                            .btn-danger {
                                background-color: var(--primary-red);
                                border: none;
                                border-radius: 20px;
                                padding: 6px 16px;
                                transition: all 0.3s ease;
                            }

                            .btn-danger:hover {
                                background-color: #c92a37;
                                transform: translateY(-2px);
                                box-shadow: 0 5px 15px rgba(230, 57, 70, 0.4);
                            }

                            .section-title {
                                color: var(--secondary-blue);
                                font-weight: 700;
                                margin-bottom: 1.5rem;
                                display: flex;
                                align-items: center;
                                gap: 0.5rem;
                            }

                            .empty-state {
                                text-align: center;
                                padding: 3rem;
                                color: #6c757d;
                            }

                            .empty-state i {
                                font-size: 3rem;
                                margin-bottom: 1rem;
                                color: #dee2e6;
                            }
                        </style>
                    </head>

                    <body>

                        <nav class="navbar navbar-expand-lg fixed-top">
                            <div class="container">
                                <a class="navbar-brand" href="${pageContext.request.contextPath}/home.jsp">
                                    <i class="bi bi-shield-check"></i> Admin Dashboard
                                </a>
                                <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                                    data-bs-target="#navbarNav">
                                    <span class="navbar-toggler-icon"></span>
                                </button>
                                <div class="collapse navbar-collapse" id="navbarNav">
                                    <ul class="navbar-nav ms-auto align-items-center">
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/home.jsp">Home</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="${pageContext.request.contextPath}/search">Search Donors</a></li>
                                        <li class="nav-item">
                                            <a class="nav-link" href="${pageContext.request.contextPath}/home.jsp">
                                                <i class="bi bi-box-arrow-right"></i> Logout
                                            </a>
                                        </li>
                                        <li class="nav-item">
                                            <button class="dark-mode-toggle" id="darkModeToggle"
                                                title="Toggle Dark Mode">
                                                <i class="bi bi-moon-fill"></i>
                                            </button>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </nav>

                        <div class="container">
                            <!-- Chart Section -->
                            <div class="dashboard-card">
                                <h4 class="section-title">
                                    <i class="bi bi-pie-chart-fill"></i> Blood Group Distribution
                                </h4>
                                <div class="chart-container">
                                    <canvas id="bloodChart"></canvas>
                                </div>
                            </div>

                            <!-- Table Section -->
                            <div class="dashboard-card">
                                <h4 class="section-title">
                                    <i class="bi bi-people-fill"></i> Registered Donors
                                </h4>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>City</th>
                                                <th>Email</th>
                                                <th>Phone</th>
                                                <th>Blood Group</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
                                                    if (donorList != null && !donorList.isEmpty()) {
                                                    for (Donor donor : donorList) { %>
                                                    <tr>
                                                        <td><strong>#<%= donor.getId() %></strong></td>
                                                        <td>
                                                            <%= donor.getFullName() %>
                                                        </td>
                                                        <td>
                                                            <i class="bi bi-geo-alt-fill text-danger"></i>
                                                            <%= donor.getCity() !=null ? donor.getCity() : "-" %>
                                                        </td>
                                                        <td>
                                                            <%= donor.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <i class="bi bi-telephone-fill text-danger"></i>
                                                            <%= donor.getPhone() %>
                                                        </td>
                                                        <td>
                                                            <span class="badge bg-danger">
                                                                <%= donor.getBloodGroup() %>
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <a href="delete?id=<%= donor.getId() %>"
                                                                class="btn btn-sm btn-danger"
                                                                onclick="return confirm('Are you sure you want to delete this donor?');">
                                                                <i class="bi bi-trash-fill"></i> Delete
                                                            </a>
                                                        </td>
                                                    </tr>
                                                    <% } } else { %>
                                                        <tr>
                                                            <td colspan="7">
                                                                <div class="empty-state">
                                                                    <i class="bi bi-inbox"></i>
                                                                    <p class="mb-0">No donors registered yet.</p>
                                                                </div>
                                                            </td>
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
                                    } %>

                                    <script>
                                        const ctx = document.getElementById('bloodChart').getContext('2d');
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
                                                    borderWidth: 3,
                                                    borderColor: '#fff'
                                                }]
                                            },
                                            options: {
                                                responsive: true,
                                                maintainAspectRatio: false,
                                                plugins: {
                                                    legend: {
                                                        position: 'right',
                                                        labels: {
                                                            font: {
                                                                family: 'Poppins',
                                                                size: 12
                                                            },
                                                            padding: 15
                                                        }
                                                    }
                                                }
                                            }
                                        });
                                    </script>

                                    <script
                                        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                                    <script>
                                        // Admin Dark Mode Toggle (separate from public pages)
                                        const darkModeToggle = document.getElementById('darkModeToggle');
                                        if (darkModeToggle) {
                                            const htmlElement = document.documentElement;
                                            const icon = darkModeToggle.querySelector('i');
                                            const currentTheme = localStorage.getItem('adminTheme') || 'light';
                                            htmlElement.setAttribute('data-theme', currentTheme);
                                            if (currentTheme === 'dark') {
                                                icon.classList.remove('bi-moon-fill');
                                                icon.classList.add('bi-sun-fill');
                                            }
                                            darkModeToggle.addEventListener('click', () => {
                                                const theme = htmlElement.getAttribute('data-theme');
                                                const newTheme = theme === 'light' ? 'dark' : 'light';
                                                htmlElement.setAttribute('data-theme', newTheme);
                                                localStorage.setItem('adminTheme', newTheme);
                                                if (newTheme === 'dark') {
                                                    icon.classList.remove('bi-moon-fill');
                                                    icon.classList.add('bi-sun-fill');
                                                } else {
                                                    icon.classList.remove('bi-sun-fill');
                                                    icon.classList.add('bi-moon-fill');
                                                }
                                            });
                                        }
                                    </script>
                    </body>

                    </html>