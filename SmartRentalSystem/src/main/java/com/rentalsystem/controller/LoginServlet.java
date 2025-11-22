package com.rentalsystem.controller;

import com.rentalsystem.dao.UserDAO;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        if (user != null) {

            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if (user.getRole().equals("tenant")) {
                response.sendRedirect("tenant-home.jsp");
            } else if (user.getRole().equals("owner")) {
                response.sendRedirect("owner-dashboard.jsp");
            } else {
                response.sendRedirect("admin-dashboard.jsp");
            }

        } else {
            response.getWriter().println("Invalid email or password");
        }
    }
}
