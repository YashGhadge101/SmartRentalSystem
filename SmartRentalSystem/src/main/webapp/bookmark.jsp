<%@ include file="header.jsp" %>

<%@ page import="java.util.List" %>
<%@ page import="com.rentalsystem.model.Room" %>
<%@ page import="com.rentalsystem.dao.BookmarkDAO" %>
<%@ page import="com.rentalsystem.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equals("tenant")) {
        response.sendRedirect("login.jsp");
        return;
    }

    BookmarkDAO dao = new BookmarkDAO();
    List<Room> rooms = dao.getBookmarkedRooms(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>Saved Rooms</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        /* Animated Background */
        body {
            margin: 0;
            padding: 40px 0;
            font-family: "Segoe UI", sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
            background-size: 400% 400%;
            animation: bgAnim 10s ease infinite;
        }

        @keyframes bgAnim {
            0%   { background-position: 0% 50%; }
            50%  { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Glassmorphic Container */
        .glass-container {
            width: 95%;
            max-width: 900px;
            margin: auto;
            background: rgba(255,255,255,0.15);
            border-radius: 20px;
            padding: 35px;
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 30px 60px rgba(0,0,0,0.35);

            animation: floatCard 2s ease-in-out infinite, fadeIn .7s ease-out;
        }

        @keyframes floatCard {
            0%   { transform: translateY(0); }
            50%  { transform: translateY(-10px); }
            100% { transform: translateY(0); }
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to   {opacity: 1; transform: translateY(0);}
        }

        h2 {
            text-align: center;
            color: white;
            font-weight: 700;
            margin-bottom: 25px;
        }

        /* Table Styling */
        table {
            background: rgba(255,255,255,0.18);
            backdrop-filter: blur(8px);
            border-radius: 12px;
            overflow: hidden;
        }

        thead {
            background: rgba(0,0,0,0.4);
            color: white;
        }

        tbody tr td {
            color: white;
            font-weight: 500;
            font-size: 15px;
        }

        /* Remove Button */
        .btn-remove {
            background: #dc2626;
            border: none;
            padding: 6px 14px;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            transition: .25s;
        }

        .btn-remove:hover {
            background: #b91c1c;
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(0,0,0,0.3);
        }

        /* Back Button */
        .btn-back {
            background: #2563eb;
            border: none;
            padding: 10px;
            color: white;
            font-size: 17px;
            border-radius: 12px;
            font-weight: 600;
            width: 100%;
            transition: .25s ease;
        }

        .btn-back:hover {
            background: #1d4ed8;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.3);
        }

        .no-bookmarks {
            text-align: center;
            color: #ffffff;
            font-size: 20px;
            font-weight: 600;
            margin-top: 20px;
        }

    </style>
</head>

<body>

<div class="glass-container">

    <h2>Your Bookmarked Rooms</h2>

    <% if (rooms.size() == 0) { %>

        <p class="no-bookmarks">You have no bookmarked rooms.</p>

    <% } else { %>

        <table class="table table-bordered align-middle text-center">

            <thead>
                <tr>
                    <th>Location</th>
                    <th>Rent (₹)</th>
                    <th>Type</th>
                    <th style="width:120px;">Remove</th>
                </tr>
            </thead>

            <tbody>
                <% for (Room r : rooms) { %>
                <tr>
                    <td><%= r.getLocation() %></td>
                    <td>₹ <%= r.getRent() %></td>
                    <td><%= r.getType() %></td>

                    <td>
                        <a href="RemoveBookmarkServlet?roomId=<%= r.getRoomId() %>">
                            <button class="btn-remove">Remove</button>
                        </a>
                    </td>
                </tr>
                <% } %>
            </tbody>

        </table>

    <% } %>

    <a href="search-room.jsp">
        <button class="btn-back mt-4">Back to Search</button>
    </a>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>
