package com.rentalsystem.controller;

import com.rentalsystem.dao.RoomDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/DeleteRoomAdminServlet")
public class DeleteRoomAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        long roomId = Long.parseLong(request.getParameter("roomId"));

        RoomDAO dao = new RoomDAO();
        dao.deleteRoom(roomId);

        response.sendRedirect("admin-dashboard.jsp");
    }
}
