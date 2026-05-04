package com.progtrack.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.progtrack.dao.UserDAO;
import com.progtrack.model.User;

//@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("user_id");
        String password = request.getParameter("password");

        UserDAO udao = new UserDAO();
        User user = udao.validateUser(userId, password);

        if (user != null) {
            HttpSession session = request.getSession();
            // Storing the entire user object in session for scalability
            session.setAttribute("currentUser", user);
            session.setAttribute("user_id", user.getUserId());
            
            response.sendRedirect("dashboard.jsp");
        } else {
            // Redirect back to login with an error parameter
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}