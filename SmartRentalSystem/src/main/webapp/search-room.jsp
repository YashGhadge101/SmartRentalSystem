<%@ page import="java.util.List" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.dao.RoomDAO" %>

<%@ include file="header.jsp" %>

<%
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");

    if (rooms == null) {
        RoomDAO dao = new RoomDAO();
        rooms = dao.getAllRooms();
    }
%>

<style>
    /* Fix header overlap */
    .page-wrapper {
        margin-top: 140px;
    }

    /* Animated Background */
    .search-bg {
        min-height: 100vh;
        padding: 40px 0;
        background: linear-gradient(135deg, #0f172a, #1e40af, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgShift 10s ease infinite;
    }

    @keyframes bgShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Glass Search Card */
    .glass-card {
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(12px);
        padding: 35px;
        border-radius: 18px;
        box-shadow: 0px 20px 50px rgba(0,0,0,0.35);
        border: 1px solid rgba(255,255,255,0.25);
        color: white;
        animation: fadeIn .7s ease-out;
    }

    label {
        color: #f8fafc;
        font-weight: 600;
        margin-bottom: 5px;
    }

    .form-control,
    .form-select {
        height: 48px;
        border-radius: 10px;
        border: none;
    }

    .btn-primary {
        height: 48px;
        font-size: 17px;
        font-weight: 600;
        border-radius: 10px;
        background-color: #2563eb;
        border: none;
    }

    .btn-primary:hover {
        background-color: #1d4ed8;
    }

    /* Room Cards */
    .room-card {
        border-radius: 14px;
        overflow: hidden;
        animation: fadeIn .7s ease-out;
        transition: .25s ease;
        background: white;
    }

    .room-card:hover {
        transform: translateY(-6px);
        box-shadow: 0px 18px 40px rgba(0,0,0,0.35);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="search-bg page-wrapper">

    <div class="container">

        <h2 class="text-center mb-4 text-white fw-bold">Find Your Next Room</h2>

        <!-- SEARCH FORM -->
        <form action="RoomSearchServlet" method="get" class="glass-card mb-4">

            <div class="row">

                <div class="col-md-4 mb-3">
                    <label>Location</label>
                    <input type="text" name="location" class="form-control" placeholder="Enter area or city">
                </div>

                <div class="col-md-4 mb-3">
                    <label>Max Rent (₹)</label>
                    <input type="number" name="rent" class="form-control" placeholder="For example: 10000">
                </div>

                <div class="col-md-4 mb-3">
                    <label>Room Type</label>
                    <select name="type" class="form-select">
                        <option value="">Any Type</option>
                        <option value="1BHK">1 BHK</option>
                        <option value="2BHK">2 BHK</option>
                        <option value="3BHK">3 BHK</option>
                        <option value="Single Room">Single Room</option>
                        <option value="PG">PG</option>
                    </select>
                </div>

            </div>

            <button type="submit" class="btn btn-primary w-100 mt-2">
                Search
            </button>

        </form>

        <!-- ROOM RESULTS -->
        <div class="row">

            <% if (rooms.isEmpty()) { %>

                <div class="alert alert-warning text-center">
                    No rooms found. Try different filters.
                </div>

            <% } else { %>

                <% for(Room r : rooms) { %>

                <div class="col-md-4">
                    <div class="card shadow room-card mb-4">

                        <img src="https://via.placeholder.com/450x250?text=Room+Image"
                             class="card-img-top" style="border-radius: 10px 10px 0 0;">

                        <div class="card-body">
                            <h5 class="card-title"><%= r.getLocation() %></h5>

                            <p class="card-text">
                                Rent: ₹ <%= r.getRent() %><br>
                                Type: <%= r.getType() %><br>
                                Available: <%= r.isAvailable() ? "Yes" : "No" %>
                            </p>

                            <a href="view-room.jsp?roomId=<%= r.getRoomId() %>"
                               class="btn btn-success w-100">
                                View Details
                            </a>
                        </div>

                    </div>
                </div>

                <% } %>

            <% } %>

        </div>

    </div>

</div>

<%@ include file="footer.jsp" %>
