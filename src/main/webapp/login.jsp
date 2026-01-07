<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - LifeLine Blood Link</title>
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
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }

            .login-container {
                background: white;
                padding: 2.5rem;
                border-radius: 12px;
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                width: 100%;
                max-width: 400px;
                text-align: center;
            }

            h2 {
                color: var(--primary-red);
                margin-bottom: 2rem;
            }

            .form-group {
                margin-bottom: 1.5rem;
                text-align: left;
            }

            label {
                display: block;
                margin-bottom: 0.5rem;
                font-weight: 600;
            }

            input {
                width: 100%;
                padding: 0.75rem;
                border: 2px solid #ddd;
                border-radius: 8px;
                font-size: 1rem;
                box-sizing: border-box;
                /* Ensure padding doesn't affect width */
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

            .error {
                color: #d32f2f;
                background-color: #ffcdd2;
                padding: 0.75rem;
                border-radius: 4px;
                margin-bottom: 1rem;
                font-size: 0.9rem;
            }

            .home-link {
                display: block;
                margin-top: 1.5rem;
                color: var(--accent-blue);
                text-decoration: none;
            }

            .home-link:hover {
                text-decoration: underline;
            }
        </style>
    </head>

    <body>

        <div class="login-container">
            <h2>Admin Login</h2>

            <% if(request.getAttribute("message") !=null) { %>
                <div class="error">
                    <%= request.getAttribute("message") %>
                </div>
                <% } %>

                    <form action="login" method="post">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" required>
                        </div>
                        <button type="submit">Login</button>
                    </form>

                    <a href="index.jsp" class="home-link">Back to Home</a>
        </div>

    </body>

    </html>