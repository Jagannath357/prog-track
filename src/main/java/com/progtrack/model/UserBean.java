package com.progtrack.model;

public class UserBean {
    private String userId;
    private String userName;
    private int totalScore;
    private int ranking;

    public UserBean(String userId, String userName, int totalScore) {
        this.userId = userId;
        this.userName = userName;
        this.totalScore = totalScore;
    }

    // Getters
    public String getUserId() { return userId; }
    public String getUserName() { return userName; }
    public int getTotalScore() { return totalScore; }
    public int getRanking() { return ranking; }
    
    // Setter for ranking (calculated in Servlet)
    public void setRanking(int ranking) { this.ranking = ranking; }
}