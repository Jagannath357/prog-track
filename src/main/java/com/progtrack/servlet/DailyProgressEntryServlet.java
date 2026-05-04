package com.progtrack.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.progtrack.dao.ProgressDAO;
import com.progtrack.model.User;

//@WebServlet("/daily-progress-entry")
public class DailyProgressEntryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String activityName = request.getParameter("activity_name");
        float hours = Float.parseFloat(request.getParameter("hours"));
        String userId = user.getUserId();

        ProgressDAO pdao = new ProgressDAO();
        // This method handles both daily_progress insert and user_score update
        boolean success = pdao.addProgressAndCalculateScore(userId, activityName, hours);

        if (success) {
            response.sendRedirect("daily_progress_entry.jsp");
        } else {
            response.sendRedirect("daily_progress_entry.jsp?error=update_failed");
        }
    }
}