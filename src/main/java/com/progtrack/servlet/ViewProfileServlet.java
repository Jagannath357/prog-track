package com.progtrack.servlet;

import com.progtrack.dao.UserDAO;
import com.progtrack.model.User;
import com.progtrack.model.UserBean;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/viewProfile")
public class ViewProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // 2. Check user status in session
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String targetUserId = request.getParameter("userId");
        User currentUser = (User) session.getAttribute("currentUser");
        System.out.println(currentUser.getUserId());
        System.out.println(targetUserId);

        // 4. Check if userId parameter exists
        if (targetUserId == null || targetUserId.isEmpty()) {
            response.sendRedirect("error.jsp");
            return;
        }

        // 3. If viewing own profile, redirect to /profile
        if (targetUserId.equals(currentUser.getUserId())) {
            response.sendRedirect("profile"); // Assume you have this or update to your path
            return;
        }

        // Fetch other user data using the Rank Query
        UserDAO dao = new UserDAO();
        UserBean otherUser = dao.getRankedUserById(targetUserId);

        if (otherUser != null) {
            request.setAttribute("otherUser", otherUser);
            request.getRequestDispatcher("other-profile.jsp").forward(request, response);
        } else {
            response.sendRedirect("error.jsp");
        }
    }
}