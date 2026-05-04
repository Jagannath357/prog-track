package com.progtrack.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.progtrack.dao.ActivityDAO;
import com.progtrack.model.User;

//@WebServlet("/activity-entry")
public class ActivityEntryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String activityName = request.getParameter("activity_name");
        int priority = Integer.parseInt(request.getParameter("priority"));
        int value = 11-priority;

        ActivityDAO adao = new ActivityDAO();
        boolean success = adao.addActivity(user.getUserId(), activityName, priority, value);

        if (success) {
            // Redirecting back to refresh the list
            response.sendRedirect("activity_entry.jsp?success=true");
        } else {
            response.sendRedirect("activity_entry.jsp?error=true");
        }
    }
}