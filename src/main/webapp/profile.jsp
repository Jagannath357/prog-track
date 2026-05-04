<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile | ProgTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #3b82f6;
            --accent: #06b6d4;
            --bg: #0f172a;
        }
        body { 
            background: var(--bg); 
            color: white; 
            font-family: 'Segoe UI', sans-serif; 
            margin: 0; 
            overflow-x: hidden;
        }
        .profile-card {
            max-width: 700px;
            margin: 60px auto;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 30px;
            padding: 40px;
            backdrop-filter: blur(15px);
            animation: slideUp 0.8s ease-out;
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }
        .profile-header {
            display: flex;
            align-items: center;
            gap: 30px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding-bottom: 30px;
            margin-bottom: 30px;
        }
        .avatar-circle {
            width: 120px;
            height: 120px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            font-weight: bold;
            box-shadow: 0 0 20px rgba(59, 130, 246, 0.5);
            animation: pulse 2s infinite;
        }
        .info-grid {
            display: grid;
            grid-template-cols: 1fr 1fr;
            gap: 20px;
        }
        .info-item {
            background: rgba(255, 255, 255, 0.05);
            padding: 20px;
            border-radius: 15px;
            transition: 0.3s;
        }
        .info-item:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-5px);
        }
        .label { color: #94a3b8; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; }
        .value { font-size: 1.2rem; font-weight: 600; margin-top: 5px; color: #f8fafc; }
        
        .rank-highlight {
            grid-column: span 2;
            background: linear-gradient(90deg, rgba(59,130,246,0.2), rgba(6,182,212,0.2));
            border: 1px solid var(--primary);
            text-align: center;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(50px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
    </style>
</head>
<body>
    <!-- Including the dynamic navbar updated in our previous step -->
    <%@ include file="navbar.jsp" %>

    <div class="profile-card">
        <div class="profile-header">
            <div class="avatar-circle">
                ${sessionScope.currentUser.userName.substring(0,1).toUpperCase()}
            </div>
            <div>
                <h1 style="margin: 0; font-size: 2rem;">${sessionScope.currentUser.userName}</h1>
                <p style="color: var(--primary); margin: 5px 0 0;">Member of ProgTrack Elite</p>
            </div>
        </div>

        <div class="info-grid">
            <div class="info-item rank-highlight">
                <div class="label">Current Global Standing</div>
                <div class="value" style="font-size: 2.5rem; color: #fbbf24;">
                    <i class="fas fa-trophy"></i> #${profile.ranking}
                </div>
            </div>
            
            <div class="info-item">
                <div class="label">User ID</div>
                <div class="value">@${sessionScope.currentUser.userId}</div>
            </div>

            <div class="info-item">
                <div class="label">Total Score</div>
                <div class="value">${profile.totalScore} pts</div>
            </div>

            <div class="info-item">
                <div class="label">Email</div>
                <div class="value">${sessionScope.currentUser.email}</div>
            </div>

            <div class="info-item">
                <div class="label">College</div>
                <div class="value">${sessionScope.currentUser.collegeName}</div>
            </div>
        </div>
        
        <div style="margin-top: 30px; text-align: center;">
            <a href="dashboard.jsp" style="color: #94a3b8; text-decoration: none; font-size: 0.9rem;">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>
</body>
</html>