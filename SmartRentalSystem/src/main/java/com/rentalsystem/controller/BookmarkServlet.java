package com.rentalsystem.controller;

import com.rentalsystem.dao.BookmarkDAO;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/BookmarkServlet")
public class BookmarkServlet extends HttpServlet {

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
            response.getWriter().println("Only tenants can bookmark rooms.");
            return;
        }

        long tenantId = user.getId();
        long roomId = Long.parseLong(request.getParameter("roomId"));

        BookmarkDAO dao = new BookmarkDAO();
        dao.addBookmark(tenantId, roomId);

        response.sendRedirect("bookmark.jsp");
    }
}
