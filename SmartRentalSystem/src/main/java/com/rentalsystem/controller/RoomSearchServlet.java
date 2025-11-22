package com.rentalsystem.controller;

import com.rentalsystem.dao.RoomDAO;
import com.rentalsystem.model.Room;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/RoomSearchServlet")
public class RoomSearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String location = request.getParameter("location");
        String rentStr = request.getParameter("rent");
        String type = request.getParameter("type");

        Integer maxRent = null;
        if (rentStr != null && !rentStr.isEmpty()) {
            maxRent = Integer.parseInt(rentStr);
        }

        RoomDAO dao = new RoomDAO();
        List<Room> rooms = dao.getAllRooms();

        List<Room> filteredRooms = new ArrayList<>();

        for (Room r : rooms) {

            boolean match = true;

            if (location != null && !location.isEmpty()) {
                if (!r.getLocation().toLowerCase().contains(location.toLowerCase())) {
                    match = false;
                }
            }

            if (maxRent != null && r.getRent() > maxRent) {
                match = false;
            }

            if (type != null && !type.isEmpty()) {
                if (!r.getType().equalsIgnoreCase(type)) {
                    match = false;
                }
            }

            if (match) {
                filteredRooms.add(r);
            }
        }

        request.setAttribute("rooms", filteredRooms);
        request.getRequestDispatcher("search-room.jsp").forward(request, response);
    }
}
