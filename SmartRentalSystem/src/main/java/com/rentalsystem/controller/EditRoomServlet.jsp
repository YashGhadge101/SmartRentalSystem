package com.rentalsystem.controller;

import com.rentalsystem.dao.RoomDAO;
import com.rentalsystem.model.Room;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/EditRoomServlet")
public class EditRoomServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        long roomId = Long.parseLong(request.getParameter("roomId"));
        String location = request.getParameter("location");
        int rent = Integer.parseInt(request.getParameter("rent"));
        String type = request.getParameter("type");
        String description = request.getParameter("description");
        boolean furnished = request.getParameter("furnished") != null;
        boolean available = request.getParameter("available") != null;

        Room room = new Room();
        room.setRoomId(roomId);
        room.setLocation(location);
        room.setRent(rent);
        room.setType(type);
        room.setDescription(description);
        room.setFurnished(furnished);
        room.setAvailable(available);

        RoomDAO dao = new RoomDAO();

        boolean success = dao.updateRoom(room);

        if (success) {
            response.sendRedirect("owner-dashboard.jsp");
        } else {
            response.getWriter().println("Room update failed");
        }
    }
}
