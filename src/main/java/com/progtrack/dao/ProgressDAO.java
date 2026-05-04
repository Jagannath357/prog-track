package com.progtrack.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.progtrack.model.ScoreData;
import com.progtrack.util.DBConnection;

public class ProgressDAO {
    private Connection con;

    public ProgressDAO() {
        this.con = DBConnection.getConnection();
    }

    public ResultSet getTodaysProgress(String userId) {
        String sql = "SELECT * FROM daily_progress WHERE user_id = ? AND date = CURDATE()";
        try {
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, userId);
            return pst.executeQuery();
        } catch (SQLException e) { return null; }
    }

    public boolean addProgressAndCalculateScore(String userId, String actName, float hours) {
        try {
            con.setAutoCommit(false); // Start transaction

            // 1. Insert into daily_progress
            String sql1 = "INSERT INTO daily_progress (user_id, activity_name, date, hours) VALUES (?, ?, CURDATE(), ?)";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            ps1.setString(1, userId);
            ps1.setString(2, actName);
            ps1.setFloat(3, hours);
            ps1.executeUpdate();

            // 2. Calculate score (hours * priority * value) and update user_score
            String sql2 = "INSERT INTO user_score (user_id, date, total_score) " +
                          "SELECT ?, CURDATE(), (? * priority * value) FROM activities " +
                          "WHERE user_id = ? AND activity_name = ? " +
                          "ON DUPLICATE KEY UPDATE total_score = total_score + VALUES(total_score)";
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps2.setString(1, userId);
            ps2.setFloat(2, hours);
            ps2.setString(3, userId);
            ps2.setString(4, actName);
            ps2.executeUpdate();

            con.commit();
            return true;
        } catch (SQLException e) {
            try { con.rollback(); } catch (SQLException ex) {}
            return false;
        }
    }
    public float getTodayScore(String userId) {
        String sql = "SELECT total_score FROM user_score WHERE user_id = ? AND date = CURDATE()";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) return rs.getFloat("total_score");
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public List<ScoreData> getWeeklyData(String userId) {
        List<ScoreData> list = new ArrayList<>();
        String sql = "SELECT DAYNAME(date) as day, total_score FROM user_score " +
                     "WHERE user_id = ? AND YEARWEEK(date, 1) = YEARWEEK(CURDATE(), 1) " +
                     "ORDER BY date ASC";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) list.add(new ScoreData(rs.getString("day"), rs.getFloat("total_score")));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<ScoreData> getMonthlyWeeksData(String userId) {
        List<ScoreData> list = new ArrayList<>();
        String sql = "SELECT CONCAT('Week ', FLOOR((DAY(date) - 1) / 7) + 1) as wk, SUM(total_score) as total " +
                     "FROM user_score WHERE user_id = ? AND MONTH(date) = MONTH(CURDATE()) AND YEAR(date) = YEAR(CURDATE()) " +
                     "GROUP BY wk ORDER BY wk";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) list.add(new ScoreData(rs.getString("wk"), rs.getFloat("total")));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
//    public List<ScoreData> getYearlyMonthlyData(String userId) {
//        List<ScoreData> list = new ArrayList<>();
//        String sql = "SELECT MONTHNAME(date) as m_name, SUM(total_score) as total " +
//                     "FROM user_score WHERE user_id = ? AND YEAR(date) = YEAR(CURDATE()) " +
//                     "GROUP BY MONTH(date) ORDER BY MONTH(date)";
//        try (PreparedStatement pst = con.prepareStatement(sql)) {
//            pst.setString(1, userId);
//            ResultSet rs = pst.executeQuery();
//            while (rs.next()) {
//                list.add(new ScoreData(rs.getString("m_name"), rs.getFloat("total")));
//            }
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return list;
//    }
    public List<ScoreData> getYearlyMonthlyData(String userId) {
        List<ScoreData> list = new ArrayList<>();
        
        // Corrected Query: Only selecting the Month Name and the Sum
        // We group by the month number to ensure order, but only select the name and total
        String sql = "SELECT MONTHNAME(date) AS m_name, SUM(total_score) AS total " +
                     "FROM user_score " +
                     "WHERE user_id = ? AND YEAR(date) = YEAR(CURDATE()) " +
                     "GROUP BY MONTH(date), MONTHNAME(date) " +
                     "ORDER BY MONTH(date)";
                     
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                list.add(new ScoreData(rs.getString("m_name"), rs.getFloat("total")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}