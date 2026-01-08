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

                    .card {
                        border: none;
                        border-radius: 12px;
                        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                    }

                    .btn-primary {
                        background-color: var(--primary-red);
                        border-color: var(--primary-red);
                    }

                    .btn-primary:hover {
                        background-color: #c92a37;
                        border-color: #c92a37;
                    }

                    .table thead {
                        background-color: var(--primary-red);
                        color: white;
                    }
                </style>
            </head>

            <body>

                <nav class="navbar navbar-expand-lg navbar-dark mb-4">
                    <div class="container">
                        <a class="navbar-brand" href="index.jsp">LifeLine Blood Link</a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav ms-auto">
                                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                                <li class="nav-item"><a class="nav-link active" href="search">Search Donors</a></li>
                                <li class="nav-item"><a class="nav-link" href="login.jsp">Admin Login</a></li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <div class="container">
                    <% if(request.getParameter("message") !=null) { %>
                        <div class="alert alert-info text-center">
                            <%= request.getParameter("message") %>
                        </div>
                        <% } %>

                            <div class="row justify-content-center mb-5">
                                <div class="col-md-8">
                                    <div class="card p-4">
                                        <h3 class="text-center text-danger mb-4">Find a Donor</h3>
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
                                                <button type="submit" class="btn btn-primary w-100 fw-bold">Search
                                                    Donors</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>

                            <% List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
                                    if (donorList != null && !donorList.isEmpty()) {
                                    %>
                                    <div class="card p-4">
                                        <h4 class="mb-3">Search Results</h4>
                                        <div class="table-responsive">
                                            <table class="table table-hover align-middle">
                                                <thead>
                                                    <tr>
                                                        <th>Full Name</th>
                                                        <th>City</th>
                                                        <th>Phone</th>
                                                        <th>Blood Group</th>
                                                        <th>Action</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for (Donor donor : donorList) { %>
                                                        <tr>
                                                            <td>
                                                                <%= donor.getFullName() %>
                                                            </td>
                                                            <td>
                                                                <%= donor.getCity() !=null ? donor.getCity() : "-" %>
                                                            </td>
                                                            <td>
                                                                <%= donor.getPhone() %>
                                                            </td>
                                                            <td><span class="badge bg-danger">
                                                                    <%= donor.getBloodGroup() %>
                                                                </span></td>
                                                            <td>
                                                                <a href="notify?email=<%= donor.getEmail() %>&name=<%= donor.getFullName() %>&group=<%= donor.getBloodGroup() %>"
                                                                    class="btn btn-sm btn-outline-danger">
                                                                    Notify
                                                                </a>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                    <% } else if (request.getParameter("bloodGroup") !=null ||
                                        request.getParameter("city") !=null) { %>
                                        <div class="alert alert-warning text-center">
                                            No donors found matching your criteria.
                                        </div>
                                        <% } %>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>