<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.dao.RoomDAO" %>
<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("user");

    String roomIdStr = request.getParameter("roomId");

    if (roomIdStr == null || roomIdStr.isEmpty()) {
        out.println("<h3>Invalid Room</h3>");
        return;
    }

    long roomId = Long.parseLong(roomIdStr);

    RoomDAO dao = new RoomDAO();
    Room r = dao.getRoomById(roomId);

    if (r == null) {
        out.println("<h3>Room Not Found</h3>");
        return;
    }
%>

<style>
    .view-bg {
        min-height: 100vh;
        padding: 40px 0;
        background: linear-gradient(135deg, #0f172a, #1e40af, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgMove 10s ease infinite;
    }
    @keyframes bgMove {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .room-card {
        border-radius: 16px;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.25);
        padding: 35px;
        animation: fadeIn .7s ease-out;
        color: #ffffff;
        transition: .25s ease-in-out;
    }

    .room-card:hover {
        transform: translateY(-6px);
        box-shadow: 0px 15px 40px rgba(0,0,0,0.4);
    }

    h2, h4, h5 {
        font-weight: 700;
    }

    p {
        color: #e2e8f0;
        font-size: 15px;
    }

    .btn-success, .btn-secondary {
        border-radius: 8px;
        font-weight: 600;
        padding: 12px;
    }

    .img-box {
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0px 12px 30px rgba(0,0,0,0.4);
    }

    @keyframes fadeIn {
        from { opacity:0; transform: translateY(20px); }
        to { opacity:1; transform: translateY(0); }
    }
</style>

<div class="view-bg">

    <div class="container">

        <div class="room-card shadow-lg">

            <h2 class="mb-3">Room in <%= r.getLocation() %></h2>

            <div class="row">

                <!-- Room Info -->
                <div class="col-md-6">

                    <h4>Details</h4>
                    <p><strong>Rent:</strong> ₹ <%= r.getRent() %></p>
                    <p><strong>Type:</strong> <%= r.getType() %></p>
                    <p><strong>Furnished:</strong> <%= r.isFurnished() ? "Yes" : "No" %></p>
                    <p><strong>Available:</strong> <%= r.isAvailable() ? "Available" : "Not Available" %></p>

                    <h5 class="mt-4">Description</h5>
                    <p><%= r.getDescription() %></p>

                </div>

                <!-- Image -->
                <div class="col-md-6 text-center">

                    <div class="img-box">
                        <img src="https://via.placeholder.com/450x300?text=Room+Image"
                             class="img-fluid"
                             alt="Room Image">
                    </div>

                </div>

            </div>

            <hr style="border-color: rgba(255,255,255,0.35);">

            <!-- Apply Button for Tenants -->
            <% if (user != null && "tenant".equals(user.getRole())) { %>

                <a href="ApplyForRoomServlet?roomId=<%= r.getRoomId() %>"
                   class="btn btn-success w-100 mt-2">
                    Apply For This Room
                </a>

            <% } %>

            <!-- Back Button -->
            <a href="search-room.jsp" class="btn btn-secondary w-100 mt-3">
                Back to Search
            </a>

        </div>

    </div>

</div>

<%@ include file="footer.jsp" %>
