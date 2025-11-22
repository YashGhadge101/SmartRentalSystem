package com.rentalsystem.controller;

import com.rentalsystem.dao.RoomDAO;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/DeleteRoomServlet")
public class DeleteRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String roomIdStr = request.getParameter("roomId");

        if (roomIdStr == null || roomIdStr.trim().isEmpty()) {
            response.getWriter().println("Invalid Room ID");
            return;
        }

        long roomId = Long.parseLong(roomIdStr);

        RoomDAO dao = new RoomDAO();
        boolean deleted = dao.deleteRoom(roomId);

        if (deleted) {
            // Redirect based on role
            if ("owner".equals(user.getRole())) {
                response.sendRedirect("owner-dashboard.jsp");
            } else if ("admin".equals(user.getRole())) {
                response.sendRedirect("admin-dashboard.jsp");
            }
        } else {
            response.getWriter().println("Failed to delete room.");
        }
    }
}
