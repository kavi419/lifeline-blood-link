<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.lifeline.model.Donor" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Search Donors - LifeLine Blood Link</title>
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

                    .form-container {
                        background: white;
                        padding: 2rem;
                        border-radius: 12px;
                        box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                        margin-bottom: 2rem;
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

                    select {
                        width: 100%;
                        padding: 0.75rem;
                        border: 2px solid #ddd;
                        border-radius: 8px;
                        font-size: 1rem;
                        transition: border-color 0.3s ease;
                    }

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

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        background: white;
                        border-radius: 12px;
                        overflow: hidden;
                        box-shadow: 0 10px 15px rgba(0, 0, 0, 0.05);
                    }

                    th,
                    td {
                        text-align: left;
                        padding: 1rem;
                        border-bottom: 1px solid #eee;
                    }

                    th {
                        background-color: var(--primary-red);
                        color: white;
                        font-weight: 600;
                    }

                    tr:last-child td {
                        border-bottom: none;
                    }

                    tr:hover {
                        background-color: #f9f9f9;
                    }

                    .no-results {
                        text-align: center;
                        padding: 2rem;
                        color: #777;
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
                    <div class="form-container">
                        <h3 style="text-align: center; color: var(--primary-red); margin-top: 0;">Find a Donor</h3>
                        <form action="search" method="get">
                            <div class="form-group">
                                <label for="bloodGroup">Select Blood Group</label>
                                <select id="bloodGroup" name="bloodGroup" required>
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
                            <button type="submit">Search</button>
                        </form>
                    </div>

                    <% List<Donor> donorList = (List<Donor>) request.getAttribute("donorList");
                            String searchedGroup = request.getParameter("bloodGroup");
                            %>

                            <% if (searchedGroup !=null) { %>
                                <% if (donorList !=null && !donorList.isEmpty()) { %>
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Full Name</th>
                                                <th>Phone Number</th>
                                                <th>Blood Group</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% for (Donor donor : donorList) { %>
                                                <tr>
                                                    <td>
                                                        <%= donor.getFullName() %>
                                                    </td>
                                                    <td>
                                                        <%= donor.getPhone() %>
                                                    </td>
                                                    <td>
                                                        <%= donor.getBloodGroup() %>
                                                    </td>
                                                </tr>
                                                <% } %>
                                        </tbody>
                                    </table>
                                    <% } else { %>
                                        <div class="no-results">
                                            <h3>No donors found for group <%= searchedGroup %> yet.</h3>
                                        </div>
                                        <% } %>
                                            <% } %>
                </div>

                <footer>
                    &copy; 2024 LifeLine Blood Link. All rights reserved.
                </footer>

            </body>

            </html>