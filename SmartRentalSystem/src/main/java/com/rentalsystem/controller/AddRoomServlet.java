package com.rentalsystem.controller;

import com.rentalsystem.dao.RoomDAO;
import com.rentalsystem.model.Room;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/AddRoomServlet")
public class AddRoomServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check login
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User owner = (User) session.getAttribute("user");

        // Ensure role is OWNER
        if (!"owner".equals(owner.getRole())) {
            response.getWriter().println("Only owners can add rooms!");
            return;
        }

        // Fetch form data
        String location = request.getParameter("location");
        String rentStr = request.getParameter("rent");
        String type = request.getParameter("type");
        String description = request.getParameter("description");
        String furnishedStr = request.getParameter("furnished");

        int rent = Integer.parseInt(rentStr);
        boolean furnished = furnishedStr != null && furnishedStr.equals("yes");

        // Create room object
        Room room = new Room();
        room.setOwnerId(owner.getId());
        room.setLocation(location);
        room.setRent(rent);
        room.setType(type);
        room.setDescription(description);
        room.setFurnished(furnished);
        room.setAvailable(true);

        // Save room
        RoomDAO dao = new RoomDAO();
        boolean success = dao.addRoom(room);

        if (success) {
            response.sendRedirect("owner-dashboard.jsp");
        } else {
            response.getWriter().println("Failed to add room");
        }
    }
}
