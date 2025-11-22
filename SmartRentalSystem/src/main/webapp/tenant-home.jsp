<%@ page import="java.util.List" %>
<%@ page import="com.rentalsystem.dao.RoomDAO" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User tenant = (User) session.getAttribute("user");

    if (tenant == null || !"tenant".equals(tenant.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    RoomDAO dao = new RoomDAO();
    List<Room> latestRooms = dao.getAllRooms();
    List<Room> recommended = dao.getRecommendedRooms(tenant.getId());
%>

<style>
    /* Full-page animated BG */
    .tenant-bg {
        min-height: 100vh;
        background: linear-gradient(135deg, #0f172a, #1e40af, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: tenantBgMove 10s ease infinite;
        padding-bottom: 50px;
    }
    @keyframes tenantBgMove {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Floating card for actions */
    .action-card, .room-card {
        border-radius: 14px;
        animation: fadeIn .7s ease-out;
        transition: .25s ease;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.25);
        color: white;
    }

    .action-card:hover, .room-card:hover {
        transform: translateY(-6px);
        box-shadow: 0px 15px 40px rgba(0,0,0,0.4);
    }

    .card-body {
        color: #ffffff;
    }

    /* Fade animation */
    @keyframes fadeIn {
        from { opacity:0; transform: translateY(15px); }
        to   { opacity:1; transform: translateY(0); }
    }

    h2, h3, h4, h5 {
        color: #ffffff;
        font-weight: 700;
    }

    p {
        color: #e2e8f0;
        font-size: 15px;
    }

    .btn-primary, .btn-success, .btn-warning {
        border-radius: 10px;
        font-weight: 600;
    }
</style>

<div class="tenant-bg">

<!-- HERO SECTION -->
<div class="container-fluid p-5 mb-5"
     style="border-radius: 0 0 25px 25px; color:white; text-align:center;">

    <h1 class="fw-bold">Welcome, <%= tenant.getName() %></h1>
    <p class="mt-3" style="font-size:18px;">
        Find Rooms, Match Roommates, and Live Comfortably
    </p>

</div>

<div class="container">

    <!-- MAIN ACTION CARDS -->
    <div class="row text-center mb-5">

        <div class="col-md-4">
            <div class="action-card p-4 shadow">
                <h4>Search Rooms</h4>
                <p>Find the perfect room by budget and area.</p>
                <a href="search-room.jsp" class="btn btn-primary w-100">Search</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="action-card p-4 shadow">
                <h4>Fill Preferences</h4>
                <p>Improve your roommate matching accuracy.</p>
                <a href="preferences.jsp" class="btn btn-success w-100">Fill Preferences</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="action-card p-4 shadow">
                <h4>Find Roommate</h4>
                <p>Smart matching based on lifestyle.</p>
                <a href="match-roommates.jsp" class="btn btn-warning w-100">Find Match</a>
            </div>
        </div>

    </div>

    <!-- RECOMMENDED ROOMS -->
    <h3 class="mb-4">Recommended For You</h3>

    <% if (recommended == null || recommended.isEmpty()) { %>

        <div class="alert alert-info mb-4">
            No recommendations yet. Fill your preferences first.
        </div>

    <% } else { %>

        <div class="row mb-5">

            <% for (Room r : recommended) { %>
                <div class="col-md-4">
                    <div class="room-card shadow mb-4">

                        <img src="https://via.placeholder.com/450x250?text=Recommended+Room"
                             class="card-img-top"
                             style="border-radius:10px 10px 0 0;">

                        <div class="card-body">
                            <h5><%= r.getLocation() %></h5>
                            <p>Rent: ₹ <%= r.getRent() %><br>Type: <%= r.getType() %></p>

                            <a href="view-room.jsp?roomId=<%= r.getRoomId() %>" 
                               class="btn btn-primary w-100">
                                View Details
                            </a>
                        </div>

                    </div>
                </div>
            <% } %>

        </div>

    <% } %>

    <!-- RECENT ROOMS -->
    <h3 class="mb-4">Recently Added Rooms</h3>

    <% if (latestRooms == null || latestRooms.isEmpty()) { %>

        <div class="alert alert-info mt-3">
            No rooms available right now.
        </div>

    <% } else { %>

        <div class="row mt-3">

            <% for (Room r : latestRooms) { %>

            <div class="col-md-4">
                <div class="room-card shadow mb-4">

                    <img src="https://via.placeholder.com/450x250?text=Room+Image"
                         class="card-img-top"
                         style="border-radius:10px 10px 0 0;">

                    <div class="card-body">
                        <h5><%= r.getLocation() %></h5>
                        <p>Rent: ₹ <%= r.getRent() %><br>Type: <%= r.getType() %></p>

                        <a href="view-room.jsp?roomId=<%= r.getRoomId() %>" 
                           class="btn btn-success w-100">
                            View Details
                        </a>
                    </div>

                </div>
            </div>

            <% } %>

        </div>

    <% } %>

</div>

</div>

<%@ include file="footer.jsp" %>
