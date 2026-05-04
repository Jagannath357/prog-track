package com.progtrack.servlet;

import com.progtrack.dao.UserDAO;
import com.progtrack.model.User;
import com.progtrack.model.UserBean;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/search")
public class SearchUserServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        String userIdParam = request.getParameter("userId");
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        // 2b. Check if no userId parameter is present
        if (userIdParam == null || userIdParam.trim().isEmpty()) {
            request.setAttribute("message", "search an user to view");
            request.getRequestDispatcher("search-user.jsp").forward(request, response);
            return;
        }

        // 2a. Check if searched userId is the same as session user
        if (currentUser != null && userIdParam.equals(currentUser.getUserId())) {
            response.sendRedirect("profile");
            return;
        }

        // 3. Perform search (Reuse DAO method or add a specific one)
        UserDAO dao = new UserDAO();
        List<UserBean> results = dao.searchUsers(userIdParam); // Method implementation below
        
        request.setAttribute("searchResults", results);
        request.getRequestDispatcher("search-user.jsp").forward(request, response);
    }
}