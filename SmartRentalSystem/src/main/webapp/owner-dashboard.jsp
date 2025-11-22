<%@ page import="java.util.List" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.dao.RoomDAO" %>
<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User owner = (User) session.getAttribute("user");

    if (owner == null || !"owner".equals(owner.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    RoomDAO dao = new RoomDAO();
    List<Room> rooms = dao.getRoomsByOwner(owner.getId());
%>

<style>
    /* Page Background */
    .owner-bg {
        min-height: 100vh;
        padding: 40px 0;
        background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgFlow 10s ease infinite;
    }

    @keyframes bgFlow {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Glass Container */
    .owner-glass {
        padding: 35px;
        background: rgba(255,255,255,0.13);
        backdrop-filter: blur(14px);
        border-radius: 18px;
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 25px 60px rgba(0,0,0,0.35);
        animation: fadeIn .7s ease-out;
        color: white;
    }

    /* Room Card */
    .room-card-premium {
        background: rgba(255,255,255,0.14);
        backdrop-filter: blur(12px);
        border-radius: 18px;
        border: 1px solid rgba(255,255,255,0.25);
        padding-bottom: 15px;
        color: white;
        box-shadow: 0px 18px 40px rgba(0,0,0,0.25);
        animation: floatCard 3s infinite ease-in-out, fadeIn .7s ease-out;
        transition: .3s;
    }

    .room-card-premium:hover {
        transform: translateY(-6px);
    }

    .room-img {
        border-radius: 18px 18px 0 0;
        width: 100%;
        height: 230px;
        object-fit: cover;
    }

    @keyframes floatCard {
        0% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
        100% { transform: translateY(0); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    /* Buttons */
    .btn-modern {
        border-radius: 10px;
        font-weight: 600;
        border: none;
        height: 42px;
        transition: .25s;
    }

    .btn-edit {
        background: #2563eb;
    }

    .btn-edit:hover {
        background: #1d4ed8;
        transform: translateY(-2px);
    }

    .btn-delete {
        background: #dc2626;
    }

    .btn-delete:hover {
        background: #b91c1c;
        transform: translateY(-2px);
    }

    /* Floating Add button */
    .btn-add-room {
        position: fixed;
        bottom: 30px;
        right: 30px;
        padding: 12px 22px;
        border-radius: 50px;
        z-index: 5000;
        background: #16a34a;
        color: white;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.3);
        font-weig
