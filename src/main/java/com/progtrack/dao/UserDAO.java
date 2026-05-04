package com.progtrack.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.progtrack.model.User;
import com.progtrack.model.UserBean;
import com.progtrack.util.DBConnection;

public class UserDAO {
    private Connection con;

    public UserDAO() {
        this.con = DBConnection.getConnection();
    }

    public boolean registerUser(User user) {
        boolean status = false;
        String sql = "INSERT INTO user (user_id, user_name, password, email, college_name, gender) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, user.getUserId());
            pst.setString(2, user.getUserName());
            pst.setString(3, user.getPassword());
            pst.setString(4, user.getEmail());
            pst.setString(5, user.getCollegeName());
            pst.setString(6, user.getGender());
            status = pst.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return status;
    }
    public User validateUser(String userId, String password) {
        User user = null;
        String sql = "SELECT * FROM user WHERE user_id = ? AND password = ?";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            pst.setString(2, password);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setUserId(rs.getString("user_id"));
                user.setUserName(rs.getString("user_name"));
                user.setEmail(rs.getString("email"));
                user.setCollegeName(rs.getString("college_name"));
                user.setGender(rs.getString("gender"));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return user;
    }
    public List<UserBean> getLeaderboard() {
        List<UserBean> list = new ArrayList<>();
        // Query to calculate rank for ALL users based on total_score
        String sql = "SELECT u.user_id, u.user_name, t.total_points, t.rnk " +
                     "FROM user u JOIN (" +
                     "    SELECT user_id, SUM(total_score) AS total_points, " +
                     "    RANK() OVER (ORDER BY SUM(total_score) DESC) AS rnk " +
                     "    FROM user_score GROUP BY user_id" +
                     ") AS t ON u.user_id = t.user_id ORDER BY t.rnk ASC";

        try (PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            
            while (rs.next()) {
                UserBean bean = new UserBean(
                    rs.getString("user_id"),
                    rs.getString("user_name"),
                    rs.getInt("total_points")
                );
                bean.setRanking(rs.getInt("rnk"));
                list.add(bean);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    public User getUserById(String userId) {
        User user = null;
        String sql = "SELECT user_id, user_name, email, college_name, gender, ranking FROM user WHERE user_id = ?";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setUserId(rs.getString("user_id"));
                user.setUserName(rs.getString("user_name"));
                user.setEmail(rs.getString("email"));
                user.setCollegeName(rs.getString("college_name"));
                user.setGender(rs.getString("gender"));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return user;
    }
    public UserBean getRankedUserById(String userId) {
        UserBean bean = null;
        String sql = "SELECT * FROM (" +
                     "  SELECT u.user_id, u.user_name, u.college_name, SUM(us.total_score) as total_points, " +
                     "  RANK() OVER (ORDER BY SUM(us.total_score) DESC) AS rnk " +
                     "  FROM user u " +
                     "  LEFT JOIN user_score us ON u.user_id = us.user_id " +
                     "  GROUP BY u.user_id" +
                     ") AS t WHERE user_id = ?";

        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                bean = new UserBean(rs.getString("user_id"), rs.getString("user_name"), rs.getInt("total_points"));
                bean.setRanking(rs.getInt("rnk"));
                // Optionally add more fields if UserBean supports them
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return bean;
    }
    public UserBean getProfileData(String userId) {
        UserBean bean = null;
        // Using RANK() window function to calculate rank on the fly
        String sql = "SELECT * FROM (" +
                     "  SELECT u.user_id, u.user_name, u.email, u.college_name, u.gender, " +
                     "  SUM(us.total_score) as total_points, " +
                     "  RANK() OVER (ORDER BY SUM(us.total_score) DESC) AS rnk " +
                     "  FROM user u " +
                     "  LEFT JOIN user_score us ON u.user_id = us.user_id " +
                     "  GROUP BY u.user_id" +
                     ") AS t WHERE user_id = ?";

        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, userId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                bean = new UserBean(rs.getString("user_id"), rs.getString("user_name"), rs.getInt("total_points"));
                bean.setRanking(rs.getInt("rnk"));
                // You can add more setters to UserBean if you want to display email/college
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return bean;
    }
    public List<UserBean> searchUsers(String query) {
        List<UserBean> list = new ArrayList<>();
        String sql = "SELECT user_id, user_name FROM user WHERE user_id LIKE ? OR user_name LIKE ?";
        try (PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, "%" + query + "%");
            pst.setString(2, "%" + query + "%");
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                UserBean bean = new UserBean(rs.getString("user_id"), rs.getString("user_name"), 0);
                list.add(bean);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}