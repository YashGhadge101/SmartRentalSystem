<%@ page import="com.rentalsystem.model.User" %>

<%
    User loggedUser = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Smart Rental House Finder</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css">

    <style>
        /* Global Gradient Background */
        body {
            margin: 0;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
            background-size: 400% 400%;
            animation: bgAnimation 10s ease infinite;
            font-family: 'Segoe UI', sans-serif;
        }

        @keyframes bgAnimation {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Glass Navbar */
        .glass-navbar {
            background: rgba(255,255,255,0.12) !important;
            backdrop-filter: blur(14px);
            border-bottom: 1px solid rgba(255,255,255,0.2);
            box-shadow: 0 6px 25px rgba(0,0,0,0.25);
            animation: fadeIn .6s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* Navbar Brand Style */
        .navbar-brand {
            font-size: 26px;
            font-weight: 700;
            color: #ffffff !important;
            letter-spacing: 0.5px;
        }

        /* Nav Link Styling */
        .nav-link {
            color: #e2e8f0 !important;
            font-weight: 600;
            margin-left: 10px;
            transition: 0.25s ease;
        }

        .nav-link:hover {
            color: #60a5fa !important;
            transform: translateY(-2px);
        }

        .nav-link.text-danger:hover {
            color: #f87171 !important;
        }

    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg glass-navbar">
    <div class="container">

        <a class="navbar-brand" href="index.jsp">SmartRental</a>

        <button class="navbar-toggler" type="button" 
                data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <% if (loggedUser == null) { %>

                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp">Login</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="register.jsp">Register</a>
                    </li>

                <% } else { %>

                    <% if ("owner".equals(loggedUser.getRole())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="owner-dashboard.jsp">Dashboard</a>
                        </li>
                    <% } %>

                    <% if ("tenant".equals(loggedUser.getRole())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="tenant-dashboard.jsp">Dashboard</a>
                        </li>
                    <% } %>

                    <li class="nav-item">
                        <a class="nav-link text-danger" href="LogoutServlet">Logout</a>
                    </li>

                <% } %>

            </ul>

        </div>
    </div>
</nav>
