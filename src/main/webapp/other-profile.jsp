<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>${otherUser.userName}'s Profile | ProgTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #0f172a; color: white; font-family: 'Segoe UI', sans-serif; margin: 0; }
        .profile-container { max-width: 600px; margin: 80px auto; padding: 40px; background: rgba(255,255,255,0.03); 
                             border: 1px solid rgba(255,255,255,0.1); border-radius: 24px; text-align: center; }
        .profile-avatar { width: 100px; height: 100px; background: linear-gradient(45deg, #3b82f6, #06b6d4); 
                          border-radius: 50%; margin: 0 auto 20px; display: flex; align-items: center; 
                          justify-content: center; font-size: 2.5rem; font-weight: bold; }
        .rank-tag { display: inline-block; background: #fbbf24; color: #000; padding: 5px 15px; 
                    border-radius: 50px; font-weight: 800; font-size: 0.9rem; margin-bottom: 10px; }
        .stats-grid { display: grid; grid-template-cols: 1fr 1fr; gap: 20px; margin-top: 30px; }
        .stat-card { background: rgba(255,255,255,0.05); padding: 20px; border-radius: 16px; }
        .stat-value { font-size: 1.5rem; font-weight: bold; color: #3b82f6; }
    </style>
</head>
<body>
    <%@ include file="navbar.jsp" %>
    <div class="profile-container">
        <div class="rank-tag"><i class="fas fa-trophy"></i> Rank #${otherUser.ranking}</div>
        <div class="profile-avatar">${otherUser.userName.substring(0,1)}</div>
        <h1 style="margin: 0;">${otherUser.userName}</h1>
        <p style="color: #94a3b8;">@${otherUser.userId}</p>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-value">${otherUser.totalScore}</div>
                <div style="font-size: 0.8rem; color: #64748b; text-transform: uppercase;">Total Score</div>
            </div>
            <div class="stat-card">
                <div class="stat-value"><i class="fas fa-fire"></i> Active</div>
                <div style="font-size: 0.8rem; color: #64748b; text-transform: uppercase;">Status</div>
            </div>
        </div>
        <button onclick="history.back()" style="margin-top: 30px; background: transparent; border: 1px solid #334155; 
                color: #94a3b8; padding: 10px 25px; border-radius: 8px; cursor: pointer;">Go Back</button>
    </div>
</body>
</html>