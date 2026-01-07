<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - LifeLine Blood Link</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #F1FAEE;
                display: flex;
                align-items: center;
                justify-content: center;
                height: 100vh;
            }

            .login-card {
                background: white;
                padding: 2.5rem;
                border-radius: 12px;
                box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                width: 100%;
                max-width: 400px;
            }

            .btn-primary {
                background-color: #E63946;
                border-color: #E63946;
            }
        </style>
    </head>

    <body>

        <div class="login-card">
            <h3 class="text-center text-danger mb-4">Admin Login</h3>

            <% if(request.getAttribute("message") !=null) { %>
                <div class="alert alert-danger p-2 text-center">
                    <%= request.getAttribute("message") %>
                </div>
                <% } %>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label for="username" class="form-label fw-bold">Username</label>
                            <input type="text" class="form-control" id="username" name="username" required>
                        </div>
                        <div class="mb-4">
                            <label for="password" class="form-label fw-bold">Password</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 fw-bold">Login</button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="index.jsp" class="text-decoration-none text-secondary">Back to Home</a>
                    </div>
        </div>

    </body>

    </html>