package com.progtrack.servlet;

import com.progtrack.dao.UserDAO;
import com.progtrack.model.User;
import com.progtrack.model.UserBean;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        // Security check: Redirect to login if session is invalid
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        UserDAO dao = new UserDAO();
        UserBean profileData = dao.getProfileData(currentUser.getUserId());

        request.setAttribute("profile", profileData);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}