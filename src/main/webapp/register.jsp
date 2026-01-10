<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - LifeLine Blood Link</title>
        <!-- Bootstrap 5 CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap"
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

            /* Highlight the Register link itself if we are on the page, or keep button style? 
           User asked for 'Register' button in nav. Let's keep consistency. */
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

            .form-card {
                background: white;
                padding: 3rem;
                border-radius: 15px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
                max-width: 600px;
                margin: 3rem auto;
                border-top: 5px solid var(--primary-red);
            }

            .form-label {
                font-weight: 600;
                color: var(--secondary-blue);
            }

            .form-control,
            .form-select {
                border-radius: 10px;
                padding: 0.75rem;
                border: 1px solid #dee2e6;
            }

            .form-control:focus,
            .form-select:focus {
                border-color: var(--primary-red);
                box-shadow: 0 0 0 0.25rem rgba(230, 57, 70, 0.25);
            }

            [data-theme="dark"] .form-control,
            [data-theme="dark"] .form-select {
                background-color: #2C2C3E;
                color: #E0E0E0;
                border-color: #333;
            }

            [data-theme="dark"] .form-card {
                background-color: var(--card-bg);
            }

            .btn-submit {
                background-color: var(--secondary-blue);
                color: white;
                padding: 1rem;
                font-weight: 700;
                border-radius: 10px;
                transition: all 0.3s ease;
                width: 100%;
                border: none;
            }

            .btn-submit:hover {
                background-color: #162842;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(29, 53, 87, 0.3);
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
            <div class="form-card">
                <h2 class="text-center mb-4 fw-bold" style="color: var(--secondary-blue);">Join Our Community</h2>
                <p class="text-center text-muted mb-4">Fill out the form below to become a lifeline for someone in need.
                </p>

                <% String msg=(String) request.getAttribute("message"); if (msg !=null && msg.contains("failed")) { %>
                    <div class="alert alert-danger text-center" role="alert">
                        <%= msg %>
                    </div>
                    <% } %>

                        <form action="register" method="post">
                            <div class="mb-3">
                                <label for="fullName" class="form-label">Full Name</label>
                                <input type="text" class="form-control" id="fullName" name="fullName" required
                                    placeholder="John Doe">
                            </div>
                            <div class="mb-3">
                                <label for="email" class="form-label">Email Address</label>
                                <input type="email" class="form-control" id="email" name="email" required
                                    placeholder="name@example.com">
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="phone" class="form-label">Phone Number</label>
                                    <input type="tel" class="form-control" id="phone" name="phone" required
                                        placeholder="(123) 456-7890">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="city" class="form-label">City</label>
                                    <input type="text" class="form-control" id="city" name="city" required
                                        placeholder="New York">
                                </div>
                            </div>
                            <div class="mb-4">
                                <label for="bloodGroup" class="form-label">Blood Group</label>
                                <select class="form-select" id="bloodGroup" name="bloodGroup" required>
                                    <option value="" disabled selected>Select Blood Group</option>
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
                            <button type="submit" class="btn-submit">Complete Registration</button>
                        </form>
            </div>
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