<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"owner".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Room</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        /* Animated Background */
        body {
            margin: 0;
            font-family: "Segoe UI", sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
            background-size: 400% 400%;
            animation: bgAnim 10s ease infinite;
        }

        @keyframes bgAnim {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Glassmorphic Card */
        .glass-card {
            background: rgba(255,255,255,0.15);
            border-radius: 18px;
            padding: 35px;
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 25px 60px rgba(0,0,0,0.35);

            animation: floatCard 2s ease-in-out infinite, fadeIn .7s ease-out;
        }

        @keyframes floatCard {
            0%   {transform: translateY(0);}
            50%  {transform: translateY(-10px);}
            100% {transform: translateY(0);}
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to   {opacity: 1; transform: translateY(0);}
        }

        /* Inputs */
        .form-control, .form-select, textarea {
            height: 47px;
            border-radius: 10px !important;
            border: none;
            transition: .2s;
        }

        .form-control:focus, textarea:focus, .form-select:focus {
            box-shadow: 0 0 0 3px rgba(96,165,250,.7);
        }

        textarea {
            height: auto !important;
        }

        label {
            font-weight: 600;
            color: white;
        }

        /* Buttons */
        .btn-primary-custom {
            height: 48px;
            border-radius: 12px;
            background: #2563eb;
            border: none;
            color: white;
            font-size: 17px;
            font-weight: 600;
            transition: .25s;
        }

        .btn-primary-custom:hover {
            background: #1d4ed8;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,0,0,.3);
        }

        .btn-secondary-custom {
            height: 48px;
            border-radius: 12px;
            background: rgba(255,255,255,0.25);
            border: none;
            color: white;
            font-size: 16px;
            font-weight: 500;
            transition: .25s;
        }

        .btn-secondary-custom:hover {
            background: rgba(255,255,255,0.35);
            transform: translateY(-2px);
        }

        h2, h4, p {
            color: white;
        }

        .hero-box {
            text-align: center;
            padding: 20px;
        }

    </style>
</head>

<body>

<!-- HERO SECTION -->
<div class="container-fluid hero-box">
    <h2 class="fw-bold">Add a New Room</h2>
    <p>List your property quickly and easily</p>
</div>

<div class="container mt-4" style="max-width: 850px;">

    <form action="AddRoomServlet" method="post" class="glass-card">

        <h4 class="mb-3" style="color:white;">Room Information</h4>

        <div class="mb-3">
            <label>Location</label>
            <input type="text" name="location" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Rent (₹)</label>
            <input type="number" name="rent" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Room Type</label>
            <select name="type" class="form-select" required>
                <option value="1BHK">1 BHK</option>
                <option value="2BHK">2 BHK</option>
                <option value="3BHK">3 BHK</option>
                <option value="Single Room">Single Room</option>
                <option value="PG">PG</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Description</label>
            <textarea name="description" class="form-control" rows="4" required></textarea>
        </div>

        <div class="mb-4">
            <label>Furnished</label>
            <select name="furnished" class="form-select">
                <option value="yes">Yes</option>
                <option value="no">No</option>
            </select>
        </div>

        <!-- Global Blue Add Button -->
        <button type="submit" class="btn-primary-custom w-100">Add Room</button>

        <!-- Secondary Button -->
        <a href="owner-dashboard.jsp" class="btn-secondary-custom w-100 mt-3 text-center pt-2">
            Back to Dashboard
        </a>

    </form>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>
