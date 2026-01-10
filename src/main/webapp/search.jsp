<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.lifeline.model.Donor" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Search Donors - LifeLine Blood Link</title>
                <!-- Bootstrap 5 CSS -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <!-- Google Fonts -->
                <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
                    rel="stylesheet">
                <!-- Bootstrap Icons -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css"
                    rel="stylesheet">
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

                    .btn-register {
                        background-color: var(--primary-red);
                        color: white !important;
                        border-radius: 25px;
                        padding: 8px 25px;
                        transition: transform 0.3s ease, background-color 0.3s ease;
                    }

                    .btn-register:hover {
                        background-color: #c92a37;
                        transform: translateY(-2px);
                        color: white !important;
                    }

                    .btn-register::after {
                        display: none;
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

                    .search-card {
                        background: var(--card-bg);
                        border-radius: 15px;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
                        padding: 2.5rem;
                        margin-bottom: 2rem;
                        border-top: 4px solid var(--primary-red);
                        transition: background-color 0.3s ease;
                    }

                    [data-theme="dark"] .search-card {
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                    }

                    .results-card {
                        background: var(--card-bg);
                        border-radius: 15px;
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
                        padding: 2rem;
                        border-top: 4px solid var(--secondary-blue);
                        animation: fadeIn 0.5s ease-in;
                        transition: background-color 0.3s ease;
                        margin-bottom: 2rem;
                    }

                    [data-theme="dark"] .results-card {
                        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                    }

                    .results-title {
                        color: var(--text-dark);
                        font-weight: 700;
                        margin-bottom: 1.5rem;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }

                    .donor-card {
                        background: var(--card-bg);
                        border: 1px solid rgba(0, 0, 0, 0.1);
                        border-radius: 12px;
                        padding: 1.5rem;
                        margin-bottom: 1rem;
                        transition: all 0.3s ease;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                    }

                    [data-theme="dark"] .donor-card {
                        border-color: rgba(255, 255, 255, 0.1);
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
                    }

                    .donor-card:hover {
                        transform: translateY(-5px);
                        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
                        border-color: var(--primary-red);
                    }

                    .donor-name {
                        color: var(--text-dark);
                        font-weight: 700;
                        font-size: 1.2rem;
                        margin-bottom: 0.5rem;
                    }

                    .blood-badge {
                        background: linear-gradient(135deg, var(--primary-red), #c92a37);
                        color: white;
                        padding: 8px 16px;
                        border-radius: 20px;
                        font-weight: 600;
                        font-size: 1rem;
                    }

                    .btn-notify {
                        background-color: var(--primary-red);
                        color: white;
                        border: none;
                        padding: 8px 20px;
                        border-radius: 20px;
                        transition: all 0.3s ease;
                        font-weight: 500;
                    }

                    .btn-notify:hover {
                        background-color: #c92a37;
                        transform: translateY(-2px);
                        box-shadow: 0 5px 15px rgba(230, 57, 70, 0.4);
                        color: white;
                    }

                    .form-control,
                    .form-select {
                        background-color: var(--card-bg);
                        color: var(--text-dark);
                        border-radius: 10px;
                        padding: 0.75rem;
                        border: 1px solid rgba(0, 0, 0, 0.1);
                        transition: all 0.3s ease;
                    }

                    [data-theme="dark"] .form-control,
                    [data-theme="dark"] .form-select {
                        background-color: #2C2C3E;
                        color: #E0E0E0;
                        border-color: #333;
                    }

                    .form-control:focus,
                    .form-select:focus {
                        background-color: var(--card-bg);
                        color: var(--text-dark);
                        border-color: var(--primary-red);
                        box-shadow: 0 0 0 0.25rem rgba(230, 57, 70, 0.25);
                    }

                    .donor-info {
                        display: flex;
                        align-items: center;
                        gap: 1.5rem;
                        flex-wrap: wrap;
                        color: var(--text-light);
                    }

                    .info-item {
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }

                    .info-item i {
                        color: var(--primary-red);
                    }

                    @keyframes fadeIn {
                        from {
                            opacity: 0;
                            transform: translateY(20px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }
                </style>
            </head>

            <body>

                <nav class="navbar navbar-expand-lg fixed-top">
                    <div class="container">
                        <a class="navbar-brand" href="${pageContext.request.contextPath}/home.jsp">LifeLine Blood
                            Link</a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav ms-auto align-items-center">
                                <li class="nav-item"><a class="nav-link"
                                        href="${pageContext.request.contextPath}/home.jsp">Home</a></li>
                                <li class="nav-item"><a class="nav-link active"
                                        href="${pageContext.request.contextPath}/search">Search Donors</a></li>
                                <li class="nav-item"><a class="nav-link"
                                        href="${pageContext.request.contextPath}/login.jsp">Admin Login</a></li>
                                <li class="nav-item"><a class="nav-link btn-register ms-2"
                                        href="${pageContext.request.contextPath}/register.jsp">Register Now</a></li>
                                <li class="nav-item">
                                    <button class="dark-mode-toggle" id="darkModeToggle" title="Toggle Dark Mode">
                                        <i class="bi bi-moon-fill"></i>
                                    </button>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <div class="container">
                    <% if(request.getParameter("message") !=null) { %>
                        <div class="alert alert-info text-center alert-dismissible fade show" role="alert">
                            <%= request.getParameter("message") %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        <% } %>

                            <div class="search-card">
                                <h3 class="text-center mb-4" style="color: var(--secondary-blue); font-weight: 700;">
                                    <i class="bi bi-search"></i> Find a Blood Donor
                                </h3>
                                <form action="search" method="get" class="row g-3">
                                    <div class="col-md-6">
                                        <label for="bloodGroup" class="form-label fw-bold">Blood Group</label>
                                        <select id="bloodGroup" name="bloodGroup" class="form-select">
                                            <option value="">Any Blood Group</option>
                                            <option value="A+">A+</option>
                                            <option value="A-">A-</option>
                                            <option value="B+">B+</option>
                                            <option value="B-">B-</option>
                                            <option value="AB+">AB+</option>
                                            <option value="AB-">AB-</option>
                                            <option value="O+">O+</option>
                                            <option value="O-">O-</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="city" class="form-label fw-bold">City</label>
                                        <input type="text" class="form-control" id="city" name="city"
                                            placeholder="Enter City (Optional)">
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-primary w-100">
                                            <i class="bi bi-search"></i> Search Donors
                                        </button>
                                    </div>
                                </form>
                            </div>

                            <% List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
                                    if (donorList != null && !donorList.isEmpty()) { %>
                                    <div class="results-card">
                                        <h4 class="mb-4" style="color: var(--secondary-blue); font-weight: 700;">
                                            <i class="bi bi-people-fill"></i> Search Results (<%= donorList.size() %>
                                                donors found)
                                        </h4>

                                        <% for (Donor donor : donorList) { %>
                                            <div class="donor-card">
                                                <div class="row align-items-center">
                                                    <div class="col-md-8">
                                                        <h5 class="mb-2"
                                                            style="color: var(--secondary-blue); font-weight: 600;">
                                                            <%= donor.getFullName() %>
                                                        </h5>
                                                        <div class="donor-info">
                                                            <div class="info-item">
                                                                <i class="bi bi-geo-alt-fill"></i>
                                                                <span>
                                                                    <%= donor.getCity() !=null ? donor.getCity() : "-"
                                                                        %>
                                                                </span>
                                                            </div>
                                                            <div class="info-item">
                                                                <i class="bi bi-telephone-fill"></i>
                                                                <span>
                                                                    <%= donor.getPhone() %>
                                                                </span>
                                                            </div>
                                                            <div class="info-item">
                                                                <span class="blood-badge">
                                                                    <%= donor.getBloodGroup() %>
                                                                </span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-4 text-end mt-3 mt-md-0">
                                                        <a href="notify?email=<%= donor.getEmail() %>&name=<%= donor.getFullName() %>&group=<%= donor.getBloodGroup() %>"
                                                            class="btn btn-notify">
                                                            <i class="bi bi-bell-fill"></i> Notify Donor
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                            <% } %>
                                    </div>
                                    <% } else if (request.getParameter("bloodGroup") !=null ||
                                        request.getParameter("city") !=null) { %>
                                        <div class="alert alert-warning text-center" style="border-radius: 12px;">
                                            <i class="bi bi-exclamation-triangle-fill"></i> No donors found matching
                                            your criteria.
                                        </div>
                                        <% } %>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    // Dark Mode Toggle
                    const darkModeToggle = document.getElementById('darkModeToggle');
                    if (darkModeToggle) {
                        const htmlElement = document.documentElement;
                        const icon = darkModeToggle.querySelector('i');
                        const currentTheme = localStorage.getItem('theme') || 'light';
                        htmlElement.setAttribute('data-theme', currentTheme);
                        if (currentTheme === 'dark') {
                            icon.classList.remove('bi-moon-fill');
                            icon.classList.add('bi-sun-fill');
                        }
                        darkModeToggle.addEventListener('click', () => {
                            const theme = htmlElement.getAttribute('data-theme');
                            const newTheme = theme === 'light' ? 'dark' : 'light';
                            htmlElement.setAttribute('data-theme', newTheme);
                            localStorage.setItem('theme', newTheme);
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