package com.progtrack.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.progtrack.util.DBConnection;

//@WebServlet("/fetch-data")
public class FetchDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = (String) request.getSession().getAttribute("user_id");
        String type = request.getParameter("type");
        response.setContentType("text/html");

        if (userId == null) {
            response.getWriter().write("Session expired. Please login again.");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            
            // --- CASE 1: CUSTOM MONTH LOOKUP ---
            if ("month".equals(type)) {
                String year = request.getParameter("year");
                String month = request.getParameter("month");
                
                String sql = "SELECT SUM(total_score) as total FROM user_score " +
                             "WHERE user_id = ? AND MONTH(date) = ? AND YEAR(date) = ?";
                
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, userId);
                pst.setString(2, month);
                pst.setString(3, year);
                ResultSet rs = pst.executeQuery();
                
                if (rs.next() && rs.getObject("total") != null) {
                    response.getWriter().write("<h3>Total score for " + month + "/" + year + ": " + rs.getFloat("total") + " pts</h3>");
                } else {
                    response.getWriter().write("<h3>No data found for the selected month.</h3>");
                }
            } 
            
            // --- CASE 2: CUSTOM DATE LOOKUP (Default) ---
            else {
                String date = request.getParameter("date");
                if (date == null || date.isEmpty()) {
                    response.getWriter().write("No date provided.");
                    return;
                }

                String sql = "SELECT p.activity_name, p.hours, s.total_score FROM daily_progress p " +
                             "LEFT JOIN user_score s ON p.user_id = s.user_id AND p.date = s.date " +
                             "WHERE p.user_id = ? AND p.date = ?";
                
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, userId);
                pst.setString(2, date);
                ResultSet rs = pst.executeQuery();
                
                StringBuilder html = new StringBuilder();
                html.append("<table border='1' style='width:100%; border-collapse:collapse; margin-top:10px;'>");
                html.append("<tr style='background:#2c3e50; color:white;'><th>Activity</th><th>Hours Spent</th></tr>");
                
                float dailyTotal = 0;
                boolean found = false;
                
                while (rs.next()) {
                    found = true;
                    html.append("<tr><td style='padding:8px;'>").append(rs.getString("activity_name")).append("</td>");
                    html.append("<td style='padding:8px;'>").append(rs.getFloat("hours")).append(" hrs</td></tr>");
                    dailyTotal = rs.getFloat("total_score");
                }
                html.append("</table>");
                
                if (found) {
                    html.append("<h4 style='margin-top:15px; color:#27ae60;'>Total Score for this date: ").append(dailyTotal).append(" pts</h4>");
                    response.getWriter().write(html.toString());
                } else {
                    response.getWriter().write("No activities or scores recorded for this date.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error retrieving data: " + e.getMessage());
        }
    }
}