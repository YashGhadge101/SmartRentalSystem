package com.rentalsystem.controller;

import com.rentalsystem.dao.UserDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        long id = Long.parseLong(request.getParameter("id"));

        UserDAO dao = new UserDAO();
        dao.deleteUser(id);

        response.sendRedirect("admin-dashboard.jsp");
    }
}
