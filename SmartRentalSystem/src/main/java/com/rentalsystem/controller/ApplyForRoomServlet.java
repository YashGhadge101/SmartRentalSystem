package com.rentalsystem.controller;

import com.rentalsystem.dao.ApplicationDAO;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/ApplyForRoomServlet")
public class ApplyForRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!user.getRole().equals("tenant")) {
            response.getWriter().println("Only tenants can apply for rooms.");
            return;
        }

        String roomIdStr = request.getParameter("roomId");

        if (roomIdStr == null) {
            response.getWriter().println("Invalid Room ID");
            return;
        }

        long roomId = Long.parseLong(roomIdStr);

        ApplicationDAO dao = new ApplicationDAO();
        long appId = dao.applyForRoom(user.getId(), roomId);

        if (appId > 0) {
            response.sendRedirect("search-room.jsp?success=1");
        } else {
            response.getWriter().println("Failed to apply");
        }
    }
}
