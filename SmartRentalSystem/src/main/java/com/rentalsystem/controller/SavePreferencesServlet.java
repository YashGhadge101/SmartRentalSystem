package com.rentalsystem.controller;

import com.rentalsystem.dao.PreferencesDAO;
import com.rentalsystem.model.Preferences;
import com.rentalsystem.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/SavePreferencesServlet")
public class SavePreferencesServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        Preferences p = new Preferences();
        p.setTenantId(user.getId());
        p.setCleanliness(Integer.parseInt(request.getParameter("cleanliness")));
        p.setWakeupTime(request.getParameter("wakeup_time"));
        p.setFoodType(request.getParameter("food_type"));
        p.setSmoking(request.getParameter("smoking") != null);
        p.setDrinking(request.getParameter("drinking") != null);
        p.setPersonality(request.getParameter("personality"));

        PreferencesDAO dao = new PreferencesDAO();
        dao.savePreferences(p);

        response.sendRedirect("match-roommates.jsp");
    }
}
