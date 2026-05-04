package com.progtrack.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.progtrack.dao.UserDAO;
import com.progtrack.model.User;
import com.progtrack.util.DBConnection;

//@WebServlet("/signup")
public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = new User();
        user.setUserId(request.getParameter("user_id"));
        user.setUserName(request.getParameter("user_name"));
        user.setPassword(request.getParameter("password"));
        user.setEmail(request.getParameter("email"));
        user.setCollegeName(request.getParameter("college_name"));
        user.setGender(request.getParameter("gender"));

        UserDAO udao = new UserDAO();
        if (udao.registerUser(user)) {
            HttpSession session = request.getSession();
            session.setAttribute("user_id", user.getUserId());
            response.sendRedirect("activity_entry.jsp");
        } else {
            response.sendRedirect("signup.jsp?error=1");
        }
    }
}