<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>LifeLine Blood Link</title>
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
                text-align: center;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }

            header h1 {
                margin: 0;
                font-size: 2.5rem;
                font-weight: 700;
            }

            nav {
                background-color: #c92a37;
                padding: 0.5rem 0;
                text-align: center;
            }

            nav a {
                color: white;
                text-decoration: none;
                margin: 0 1rem;
                font-weight: 600;
                font-size: 1.1rem;
            }

            nav a:hover {
                text-decoration: underline;
            }

            .container {
                max-width: 900px;
                margin: 2rem auto;
                padding: 0 1rem;
            }

            .hero {
                text-align: center;
                padding: 3rem 0;
                background: white;
                border-radius: 12px;
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                margin-bottom: 2rem;
            }

            .hero h2 {
                color: var(--primary-red);
                font-size: 2rem;
            }

            .hero p {
                font-size: 1.1rem;
                max-width: 600px;
                margin: 0 auto;
                color: #555;
                line-height: 1.6;
            }

            .form-container {
                background: white;
                padding: 2.5rem;
                border-radius: 12px;
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                max-width: 500px;
                margin: 0 auto;
            }

            .form-group {
                margin-bottom: 1.5rem;
            }

            label {
                display: block;
                margin-bottom: 0.5rem;
                font-weight: 600;
                color: var(--dark-text);
            }

            input,
            select {
                width: 100%;
                padding: 0.75rem;
                border: 2px solid #ddd;
                border-radius: 8px;
                font-size: 1rem;
                transition: border-color 0.3s ease;
            }

            input:focus,
            select:focus {
                border-color: var(--primary-red);
                outline: none;
            }

            button {
                width: 100%;
                padding: 1rem;
                background-color: var(--primary-red);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 1.2rem;
                font-weight: 700;
                cursor: pointer;
                transition: background-color 0.3s ease;
            }

            button:hover {
                background-color: #c92a37;
            }

            .message {
                text-align: center;
                padding: 1rem;
                border-radius: 8px;
                margin-bottom: 1rem;
                font-weight: 600;
            }

            .success {
                background-color: #d4edda;
                color: #155724;
            }

            .error {
                background-color: #f8d7da;
                color: #721c24;
            }

            footer {
                text-align: center;
                padding: 2rem 0;
                margin-top: 3rem;
                color: #888;
                font-size: 0.9rem;
            }
        </style>
    </head>

    <body>

        <header>
            <h1>LifeLine Blood Link</h1>
            <p>Connecting Donors, Saving Lives</p>
        </header>

        <nav>
            <a href="index.jsp">Register as Donor</a>
            <a href="search">Search Donors</a>
            <a href="login.jsp">Admin Login</a>
        </nav>

        <div class="container">
            <% if(request.getAttribute("message") !=null) { %>
                <div class="message <%= request.getAttribute(" message").toString().contains("success") ? "success"
                    : "error" %>">
                    <%= request.getAttribute("message") %>
                </div>
                <% } %>

                    <div class="hero">
                        <h2>Why Donate Blood?</h2>
                        <p>
                            Every 2 seconds, someone needs blood. Your donation can save up to 3 lives.
                            Join our community of heroes today. Registration is simple, secure, and potentially
                            life-saving.
                        </p>
                    </div>

                    <div class="form-container">
                        <h3 style="text-align: center; color: var(--primary-red); margin-top: 0;">Donor Registration
                        </h3>
                        <form action="register" method="post">
                            <div class="form-group">
                                <label for="fullName">Full Name</label>
                                <input type="text" id="fullName" name="fullName" required placeholder="John Doe">
                            </div>
                            <div class="form-group">
                                <label for="email">Email Address</label>
                                <input type="email" id="email" name="email" required placeholder="john@example.com">
                            </div>
                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="tel" id="phone" name="phone" required placeholder="(123) 456-7890">
                            </div>
                            <div class="form-group">
                                <label for="bloodGroup">Blood Group</label>
                                <select id="bloodGroup" name="bloodGroup" required>
                                    <option value="" disabled selected>Select your Blood Group</option>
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
                            <button type="submit">Register as Donor</button>
                        </form>
                    </div>
        </div>

        <footer>
            &copy; 2024 LifeLine Blood Link. All rights reserved.
        </footer>

    </body>

    </html>