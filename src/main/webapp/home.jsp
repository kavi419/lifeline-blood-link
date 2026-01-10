<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>LifeLine Blood Link - Save Lives</title>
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
                --navbar-bg: rgba(26, 26, 46, 0.95);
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

            /* Dark Mode Toggle */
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

            /* Hero Section */
            .hero {
                padding: 100px 0;
                text-align: center;
            }

            .hero h1 {
                font-size: 3.5rem;
                font-weight: 700;
                color: var(--text-dark);
                margin-bottom: 1.5rem;
            }

            .hero h1 span {
                color: var(--primary-red);
            }

            .hero p {
                font-size: 1.25rem;
                color: var(--text-light);
                max-width: 700px;
                margin: 0 auto 2rem;
            }

            .btn-hero {
                background-color: var(--primary-red);
                color: white;
                font-size: 1.2rem;
                padding: 12px 35px;
                border-radius: 30px;
                text-decoration: none;
                transition: all 0.3s ease;
                box-shadow: 0 5px 15px rgba(230, 57, 70, 0.4);
            }

            .btn-hero:hover {
                background-color: #c92a37;
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(230, 57, 70, 0.6);
                color: white;
            }

            /* About Section */
            .about-section {
                background: var(--card-bg);
                padding: 80px 0;
                transition: background-color 0.3s ease;
            }

            .feature-card {
                text-align: center;
                padding: 2rem;
                transition: transform 0.3s ease;
            }

            .feature-card:hover {
                transform: translateY(-10px);
            }

            .feature-icon {
                font-size: 2.5rem;
                color: var(--primary-red);
                margin-bottom: 1rem;
            }

            .feature-card h3 {
                color: var(--text-dark);
            }

            .feature-card p {
                color: var(--text-light);
            }

            /* Testimonial Cards */
            .testimonial-section {
                opacity: 1;
                transform: translateY(0);
                transition: all 0.8s ease;
            }

            .testimonial-card {
                background: var(--card-bg);
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
                transition: all 0.4s ease;
                height: 100%;
            }

            [data-theme="dark"] .testimonial-card {
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.3);
            }

            .testimonial-card:hover {
                transform: translateY(-10px) scale(1.02);
                box-shadow: 0 15px 35px rgba(230, 57, 70, 0.2);
            }

            .testimonial-img {
                width: 100%;
                height: 200px;
                object-fit: cover;
            }

            .testimonial-content {
                padding: 1.5rem;
            }

            .donor-name {
                color: var(--text-dark);
                font-weight: 700;
                margin-bottom: 0.5rem;
            }

            .blood-badge-small {
                display: inline-block;
                background: linear-gradient(135deg, var(--primary-red), #c92a37);
                color: white;
                padding: 4px 12px;
                border-radius: 15px;
                font-size: 0.85rem;
                font-weight: 600;
                margin-bottom: 1rem;
            }

            .testimonial-quote {
                color: var(--text-light);
                font-style: italic;
                line-height: 1.6;
                margin-top: 1rem;
            }

            .testimonial-quote i {
                color: var(--primary-red);
                margin-right: 0.5rem;
            }

            /* Footer */
            footer {
                background-color: var(--secondary-blue);
                color: white;
                padding: 2rem 0;
                text-align: center;
                margin-top: auto;
                transition: background-color 0.3s ease;
            }

            [data-theme="dark"] footer {
                background-color: #121212;
            }

            [data-theme="dark"] .form-control,
            [data-theme="dark"] .form-select {
                background-color: #2C2C3E;
                color: #ffffff;
                border-color: #333;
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
                        <li class="nav-item"><a class="nav-link active"
                                href="${pageContext.request.contextPath}/home.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/search">Search
                                Donors</a></li>
                        <li class="nav-item"><a class="nav-link"
                                href="${pageContext.request.contextPath}/login.jsp">Admin
                                Login</a></li>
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

        <!-- Success Message Alert -->
        <% String msg=(String) request.getAttribute("message"); if (msg !=null) { %>
            <div class="container mt-4">
                <div class="alert alert-success alert-dismissible fade show shadow-sm text-center" role="alert">
                    <%= msg %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </div>
            <% } %>

                <!-- Hero Section -->
                <section class="hero">
                    <div class="container">
                        <h1>Donate Blood, <span>Save Lives</span></h1>
                        <p>Every 2 seconds, someone needs blood. Your donation can save up to three lives. Join our
                            community of heroes today and make a difference.</p>
                        <a href="${pageContext.request.contextPath}/register.jsp" class="btn-hero">Become a Donor</a>
                    </div>
                </section>

                <!-- About Section -->
                <section class="about-section">
                    <div class="container">
                        <h2 class="text-center mb-2" style="color: var(--text-dark); font-weight: 700;">
                            <i class="bi bi-heart-fill text-danger"></i> Why Donate Blood? <i
                                class="bi bi-droplet-fill text-danger"></i>
                        </h2>
                        <p class="text-center text-muted mb-5">Join our community of heroes making a difference every
                            day</p>

                        <div class="row g-5 mb-5">
                            <div class="col-md-4">
                                <div class="feature-card">
                                    <div class="feature-icon">🔍</div>
                                    <h3>Find Donors</h3>
                                    <p>Quickly connect with available blood donors in your city when it matters most.
                                    </p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="feature-card">
                                    <div class="feature-icon">🤝</div>
                                    <h3>Community</h3>
                                    <p>Join a growing network of compassionate individuals committed to saving lives.
                                    </p>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="feature-card">
                                    <div class="feature-icon">⚡</div>
                                    <h3>Fast & Secure</h3>
                                    <p>Our platform is designed for speed and reliability in emergency situations.</p>
                                </div>
                            </div>
                        </div>

                        <!-- Donor Testimonials -->
                        <h3 class="text-center mb-4" style="color: var(--text-dark); font-weight: 700;">
                            <i class="bi bi-people-fill text-danger"></i> Our Hero Donors
                        </h3>
                        <div class="row g-4 testimonial-section">
                            <div class="col-md-4">
                                <div class="testimonial-card">
                                    <img src="https://images.unsplash.com/photo-1615461066159-fea0960485d5?q=80&w=400&h=300&auto=format&fit=crop"
                                        alt="Amal Perera" class="testimonial-img">
                                    <div class="testimonial-content">
                                        <h5 class="donor-name">Amal Perera</h5>
                                        <span class="blood-badge-small">A+</span>
                                        <p class="testimonial-quote">
                                            <i class="bi bi-quote"></i>
                                            Helping others gives me peace.
                                        </p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="testimonial-card">
                                    <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=400&h=300&auto=format&fit=crop"
                                        alt="Sunethra Silva" class="testimonial-img">
                                    <div class="testimonial-content">
                                        <h5 class="donor-name">Sunethra Silva</h5>
                                        <span class="blood-badge-small">O-</span>
                                        <p class="testimonial-quote">
                                            <i class="bi bi-quote"></i>
                                            One drop can make a difference.
                                        </p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="testimonial-card">
                                    <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=400&h=300&auto=format&fit=crop"
                                        alt="Kasun Rajitha" class="testimonial-img">
                                    <div class="testimonial-content">
                                        <h5 class="donor-name">Kasun Rajitha</h5>
                                        <span class="blood-badge-small">B+</span>
                                        <p class="testimonial-quote">
                                            <i class="bi bi-quote"></i>
                                            Proud to be a blood donor.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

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