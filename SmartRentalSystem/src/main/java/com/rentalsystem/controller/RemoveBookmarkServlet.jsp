package com.rentalsystem.controller;

import com.rentalsystem.dao.BookmarkDAO;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/RemoveBookmarkServlet")
public class RemoveBookmarkServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        long roomId = Long.parseLong(request.getParameter("roomId"));

        BookmarkDAO dao = new BookmarkDAO();
        dao.removeBookmark(user.getId(), roomId);

        response.sendRedirect("bookmark.jsp");
    }
}
