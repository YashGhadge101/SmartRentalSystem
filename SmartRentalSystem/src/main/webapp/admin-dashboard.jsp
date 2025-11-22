<%@ page import="java.util.List" %>
<%@ page import="com.rentalsystem.model.User" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.dao.UserDAO" %>
<%@ page import="com.rentalsystem.dao.RoomDAO" %>

<%@ include file="header.jsp" %>

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"admin".equals(admin.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    UserDAO userDAO = new UserDAO();
    RoomDAO roomDAO = new RoomDAO();

    List<User> users = userDAO.getAllUsers();
    List<Room> rooms = roomDAO.getAllRoomsAdmin();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        /* Animated Gradient Background */
        body {
            margin: 0;
            padding-bottom: 40px;
            min-height: 100vh;
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
            background-size: 400% 400%;
            animation: bgAnim 10s ease infinite;
        }

        @keyframes bgAnim {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        /* Glassmorphic Main Box */
        .glass-box {
            background: rgba(255,255,255,0.15);
            border-radius: 18px;
            padding: 30px;
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 25px 60px rgba(0,0,0,0.35);

            animation: floatCard 2s ease-in-out infinite, fadeIn .6s ease-out;
        }

        /* Floating Animation */
        @keyframes floatCard {
            0%   {transform: translateY(0);}
            50%  {transform: translateY(-10px);}
            100% {transform: translateY(0);}
        }

        /* Fade-In */
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to   {opacity: 1; transform: translateY(0);}
        }

        /* Table Styling */
        table {
            background: rgba(255,255,255,0.18);
            backdrop-filter: blur(8px);
            border-radius: 12px;
            overflow: hidden;
            color: white;
        }

        thead {
            background: rgba(0,0,0,0.4);
            color: white;
        }

        tbody tr td {
            color: white;
            font-weight: 500;
        }

        /* Delete Button */
        .btn-delete {
            background: #dc2626;
            border: none;
            padding: 6px 10px;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            transition: .25s ease;
        }

        .btn-delete:hover {
            background: #b91c1c;
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(0,0,0,0.3);
        }

        h2, h4 {
            color: white;
            font-weight: 700;
        }

        .section-title {
            color: white;
            margin-bottom: 15px;
        }

    </style>
</head>

<body>

<div class="container mt-4">

    <div class="glass-box mb-4">
        <h2 class="text-center">Admin Dashboard</h2>
    </div>

    <!-- USERS SECTION -->
    <div class="glass-box mb-4">
        <h4 class="section-title">Registered Users</h4>

        <table class="table table-bordered align-middle text-center">
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Phone</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
                <% for (User u : users) { %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getRole() %></td>
                    <td><%= u.getPhone() %></td>

                    <td>
                        <a href="DeleteUserServlet?id=<%= u.getId() %>"
                           onclick="return confirm('Delete this user?');"
                           class="btn-delete btn-sm">Delete</a>
                    </td>
                </tr>
                <% } %>
            </tbody>

        </table>
    </div>

    <!-- ROOMS SECTION -->
    <div class="glass-box mb-5">
        <h4 class="section-title">Room Listings</h4>

        <table class="table table-bordered align-middle text-center">
            <thead>
                <tr>
                    <th>Room ID</th>
                    <th>Owner ID</th>
                    <th>Location</th>
                    <th>Rent</th>
                    <th>Type</th>
                    <th>Available</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
                <% for (Room r : rooms) { %>
                <tr>
                    <td><%= r.getRoomId() %></td>
                    <td><%= r.getOwnerId() %></td>
                    <td><%= r.getLocation() %></td>
                    <td>₹ <%= r.getRent() %></td>
                    <td><%= r.getType() %></td>
                    <td><%= r.isAvailable() ? "Yes" : "No" %></td>

                    <td>
                        <a href="DeleteRoomAdminServlet?roomId=<%= r.getRoomId() %>"
                           onclick="return confirm('Delete this room?');"
                           class="btn-delete btn-sm">Delete</a>
                    </td>
                </tr>
                <% } %>
            </tbody>

        </table>
    </div>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>
