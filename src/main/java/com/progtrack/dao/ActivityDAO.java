package com.progtrack.dao;

import java.sql.*;
import com.progtrack.util.DBConnection;

public class ActivityDAO {
    private Connection con;

    public ActivityDAO() {
        this.con = DBConnection.getConnection();
    }

    public boolean addActivity(String userId, String actName, int priority, int val) {
        String sql = "INSERT INTO activities (user_id, activity_name, priority, value) VALUES (?, ?, ?, ?)";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            pst.setString(2, actName);
            pst.setInt(3, priority);
            pst.setInt(4, val);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    public ResultSet getActivitiesByUser(String userId) {
        String sql = "SELECT * FROM activities WHERE user_id = ? ORDER BY priority";
        try {
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, userId);
            return pst.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
}