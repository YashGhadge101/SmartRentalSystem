<%@ page import="com.rentalsystem.dao.RoomDAO" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"owner".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    String roomIdStr = request.getParameter("roomId");

    if (roomIdStr == null || roomIdStr.trim().isEmpty()) {
        out.println("<h3>Invalid Room ID</h3>");
        return;
    }

    long roomId = Long.parseLong(roomIdStr);

    RoomDAO dao = new RoomDAO();
    Room room = dao.getRoomById(roomId);

    if (room == null) {
        out.println("<h3>Room Not Found</h3>");
        return;
    }
%>

<style>
    body {
        margin: 0;
        padding-bottom: 40px;
        background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgAnim 10s ease infinite;
        font-family: "Segoe UI", sans-serif;
    }

    @keyframes bgAnim {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Floating Form Card */
    .glass-card {
        background: rgba(255,255,255,0.15);
        border-radius: 20px;
        padding: 40px;
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 30px 60px rgba(0,0,0,0.35);
        color: white;
        animation: fadeIn .7s ease-out, floatCard 2s infinite ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes floatCard {
        0% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
        100% { transform: translateY(0); }
    }

    label {
        font-weight: 600;
    }

    .form-control, .form-select {
        height: 48px;
        border-radius: 10px;
        border: none;
        font-size: 16px;
    }

    .form-control:focus, .form-select:focus {
        box-shadow: 0 0 0 3px rgba(96,165,250,0.7);
    }

    textarea.form-control {
        height: auto;
    }

    .btn-primary {
        background: #2563eb !important;
        border: none;
        font-size: 17px;
        font-weight: 600;
        height: 50px;
        border-radius: 12px;
        transition: .25s;
    }

    .btn-primary:hover {
        background: #1d4ed8 !important;
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(0,0,0,0.3);
    }

    .btn-secondary {
        height: 50px;
        font-size: 17px;
        font-weight: 600;
        border-radius: 12px;
    }
</style>

<!-- HERO SECTION -->
<div class="container-fluid p-4 mb-4 text-white"
     style="border-radius:0 0 25px 25px;">
    <h2 class="fw-bold text-center">Edit Room</h2>
    <p class="text-center">Update your existing listing details</p>
</div>

<div class="container" style="max-width: 850px;">

    <div class="glass-card">

        <h3 class="text-center mb-4">Room Information</h3>

        <form action="EditRoomServlet" method="post">

            <input type="hidden" name="roomId" value="<%= room.getRoomId() %>">

            <div class="mb-3">
                <label>Location</label>
                <input type="text" name="location" class="form-control"
                       value="<%= room.getLocation() %>" required>
            </div>

            <div class="mb-3">
                <label>Rent (₹)</label>
                <input type="number" name="rent" class="form-control"
                       value="<%= room.getRent() %>" required>
            </div>

            <div class="mb-3">
                <label>Room Type</label>
                <select name="type" class="form-select" required>
                    <option value="1BHK" <%= room.getType().equals("1BHK") ? "selected" : "" %>>1 BHK</option>
                    <option value="2BHK" <%= room.getType().equals("2BHK") ? "selected" : "" %>>2 BHK</option>
                    <option value="3BHK" <%= room.getType().equals("3BHK") ? "selected" : "" %>>3 BHK</option>
                    <option value="Single Room" <%= room.getType().equals("Single Room") ? "selected" : "" %>>Single Room</option>
                    <option value="PG" <%= room.getType().equals("PG") ? "selected" : "" %>>PG</option>
                </select>
            </div>

            <div class="mb-3">
                <label>Description</label>
                <textarea name="description" class="form-control"
                          rows="4" required><%= room.getDescription() %></textarea>
            </div>

            <div class="mb-3">
                <label>Furnished</label>
                <select name="furnished" class="form-select">
                    <option value="yes" <%= room.isFurnished() ? "selected" : "" %>>Yes</option>
                    <option value="no" <%= !room.isFurnished() ? "selected" : "" %>>No</option>
                </select>
            </div>

            <div class="mb-4">
                <label>Available</label>
                <select name="available" class="form-select">
                    <option value="yes" <%= room.isAvailable() ? "selected" : "" %>>Yes</option>
                    <option value="no" <%= !room.isAvailable() ? "selected" : "" %>>No</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary w-100">Update Room</button>

            <a href="owner-dashboard.jsp" class="btn btn-secondary w-100 mt-3">
                Back to Dashboard
            </a>

        </form>

    </div>

</div>

<%@ include file="footer.jsp" %>
