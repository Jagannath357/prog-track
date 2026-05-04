package com.progtrack.servlet;

import com.progtrack.dao.UserDAO;
import com.progtrack.model.UserBean;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/leaderboard")
public class LeaderboardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    public LeaderboardServlet() {
        super();
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	
    		HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        UserDAO dao = new UserDAO();
        List<UserBean> leaderboard = dao.getLeaderboard();

        // Pass data to JSP
        request.setAttribute("leaderboard", leaderboard);
        request.getRequestDispatcher("leaderboard.jsp").forward(request, response);
    }
}