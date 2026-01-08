<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">
    <!-- DEBUG FIX FINAL -->

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>LifeLine Blood Link</title>
        <!-- Bootstrap 5 CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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

            .navbar-brand,
            .nav-link {
                color: white !important;
                font-weight: 600;
            }

            .hero-section {
                background: white;
                padding: 3rem;
                border-radius: 12px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                margin-bottom: 2rem;
                text-align: center;
            }

            .form-card {
                background: white;
                padding: 2.5rem;
                border-radius: 12px;
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                max-width: 600px;
                margin: 0 auto;
            }

            .btn-primary {
                background-color: var(--primary-red);
                border-color: var(--primary-red);
                padding: 0.75rem;
                font-weight: 700;
            }

            .btn-primary:hover {
                background-color: #c92a37;
                border-color: #c92a37;
            }

            footer {
                margin-top: 4rem;
                text-align: center;
                color: #6c757d;
                padding: 1rem;
            }
        </style>
    </head>

    <body>

        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark mb-4">
            <div class="container">
                <a class="navbar-brand" href="index.jsp">LifeLine Blood Link</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link active" href="index.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="search">Search Donors</a></li>
                        <li class="nav-item"><a class="nav-link" href="login.jsp">Admin Login</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container">
            <% String msg=(String) request.getAttribute("message"); String alertClass="danger" ; if (msg !=null &&
                msg.contains("success")) { alertClass="success" ; } if (msg !=null) { %>
                <div class="alert alert-<%= alertClass %> text-center" role="alert">
                    <%= msg %>
                </div>
                <% } %>

                    <div class="hero-section">
                        <h1 class="display-5 text-danger fw-bold">Connecting Donors, Saving Lives</h1>
                        <p class="lead text-secondary">Every 2 seconds, someone needs blood. Join our community of
                            heroes today.</p>
                    </div>

                    <div class="form-card">
                        <h3 class="text-center mb-4 text-danger">Register as a Donor</h3>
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
                            <div class="mb-3">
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
                            <button type="submit" class="btn btn-primary w-100">Register Now</button>
                        </form>
                    </div>
        </div>

        <footer>
            &copy; 2024 LifeLine Blood Link. All rights reserved.
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>