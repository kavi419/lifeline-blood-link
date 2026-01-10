<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - LifeLine Blood Link</title>
        <!-- Bootstrap 5 CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
            rel="stylesheet">
        <!-- Bootstrap Icons -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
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
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                transition: background-color 0.3s ease, color 0.3s ease;
            }

            /* Navbar Styling */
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

            /* Login Container */
            .login-container {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 2rem 0;
            }

            .login-card {
                background: white;
                padding: 3rem;
                border-radius: 15px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
                width: 100%;
                max-width: 450px;
                border-top: 5px solid var(--primary-red);
                animation: slideUp 0.6s ease-out;
            }

            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .login-card h3 {
                color: var(--secondary-blue);
                font-weight: 700;
                margin-bottom: 0.5rem;
            }

            .login-subtitle {
                color: #6c757d;
                margin-bottom: 2rem;
                font-size: 0.95rem;
            }

            .form-label {
                font-weight: 600;
                color: var(--secondary-blue);
                margin-bottom: 0.5rem;
            }

            .form-control {
                border-radius: 10px;
                padding: 0.75rem 1rem;
                border: 1px solid #dee2e6;
                transition: all 0.3s ease;
            }

            .form-control:focus {
                border-color: var(--primary-red);
                box-shadow: 0 0 0 0.25rem rgba(230, 57, 70, 0.25);
            }

            [data-theme="dark"] .form-control {
                background-color: #2C2C3E;
                color: #E0E0E0;
                border-color: #333;
            }

            [data-theme="dark"] .login-card {
                background-color: var(--card-bg);
            }

            .btn-login {
                background-color: var(--secondary-blue);
                color: white;
                padding: 0.75rem;
                font-weight: 700;
                border-radius: 10px;
                border: none;
                transition: all 0.3s ease;
                width: 100%;
            }

            .btn-login:hover {
                background-color: #162842;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(29, 53, 87, 0.3);
            }

            .back-link {
                text-align: center;
                margin-top: 1.5rem;
            }

            .back-link a {
                color: var(--secondary-blue);
                text-decoration: none;
                font-weight: 500;
                transition: color 0.3s ease;
            }

            .back-link a:hover {
                color: var(--primary-red);
            }

            /* Footer */
            footer {
                background-color: var(--secondary-blue);
                color: white;
                padding: 1.5rem 0;
                text-align: center;
                margin-top: auto;
            }
        </style>
    </head>

    <body>

        <!-- Sticky Navigation -->
        <nav class="navbar navbar-expand-lg fixed-top">
            <div class="container">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/home.jsp">LifeLine Blood Link</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto align-items-center">
                        <li class="nav-item"><a class="nav-link"
                                href="${pageContext.request.contextPath}/home.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/search">Search
                                Donors</a></li>
                        <li class="nav-item"><a class="nav-link active"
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

        <!-- Login Container -->
        <div class="login-container">
            <div class="login-card">
                <h3 class="text-center">
                    <i class="bi bi-shield-lock-fill text-danger"></i> Admin Login
                </h3>
                <p class="login-subtitle text-center">Access the admin dashboard</p>

                <% if(request.getAttribute("message") !=null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        <%= request.getAttribute("message") %>
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <% } %>

                        <form action="login" method="post">
                            <div class="mb-3">
                                <label for="username" class="form-label">
                                    <i class="bi bi-person-fill text-danger"></i> Username
                                </label>
                                <input type="text" class="form-control" id="username" name="username"
                                    placeholder="Enter your username" required>
                            </div>
                            <div class="mb-4">
                                <label for="password" class="form-label">
                                    <i class="bi bi-lock-fill text-danger"></i> Password
                                </label>
                                <input type="password" class="form-control" id="password" name="password"
                                    placeholder="Enter your password" required>
                            </div>
                            <button type="submit" class="btn-login">
                                <i class="bi bi-box-arrow-in-right"></i> Login to Dashboard
                            </button>
                        </form>

                        <div class="back-link">
                            <a href="home.jsp">
                                <i class="bi bi-arrow-left"></i> Back to Home
                            </a>
                        </div>
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <div class="container">
                <p class="mb-0">&copy; 2024 LifeLine Blood Link. Built for Humanity.</p>
            </div>
        </footer>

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