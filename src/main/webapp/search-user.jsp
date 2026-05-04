<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Search | ProgTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { 
            background: radial-gradient(circle at top right, #1e293b, #0f172a);
            color: white; font-family: 'Segoe UI', sans-serif; margin: 0; min-height: 100vh;
        }
        .container { max-width: 800px; margin: 50px auto; padding: 0 20px; }
        
        .search-container {
            background: rgba(255, 255, 255, 0.03);
            padding: 30px; border-radius: 20px; border: 1px solid rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px); margin-bottom: 40px;
        }

        .search-input-group { display: flex; gap: 10px; }
        input[type="text"] {
            flex: 1; padding: 12px 20px; border-radius: 10px; border: 1px solid rgba(255,255,255,0.2);
            background: rgba(0,0,0,0.2); color: white; outline: none;
        }
        .search-btn {
            background: #3b82f6; color: white; border: none; padding: 0 25px;
            border-radius: 10px; cursor: pointer; transition: 0.3s;
        }

        .welcome-msg {
            text-align: center; padding: 60px; color: #94a3b8;
            animation: fadeIn 1s ease-in;
        }

        .user-card {
            background: rgba(255, 255, 255, 0.05);
            margin-bottom: 15px; padding: 20px; border-radius: 15px;
            display: flex; justify-content: space-between; align-items: center;
            border: 1px solid rgba(255,255,255,0.1);
            animation: slideIn 0.5s ease-out forwards;
            opacity: 0;
        }
        .user-card:hover { background: rgba(59, 130, 246, 0.1); transform: translateX(10px); transition: 0.3s; }

        .view-btn {
            background: transparent; border: 1px solid #3b82f6; color: #3b82f6;
            padding: 8px 20px; border-radius: 8px; text-decoration: none; transition: 0.3s;
        }
        .view-btn:hover { background: #3b82f6; color: white; }

        @keyframes slideIn {
            from { transform: translateX(-30px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
    </style>
</head>
<body>
    <%@ include file="navbar.jsp" %>

    <div class="container">
        <div class="search-container">
            <form action="search" method="GET" class="search-input-group">
                <input type="text" name="userId" placeholder="Enter user Name or user Id..." required>
                <button type="submit" class="search-btn"><i class="fas fa-search"></i> Search</button>
            </form>
        </div>

        <c:choose>
            <%-- 3. Check for specific message --%>
            <c:when test="${message eq 'search an user to view'}">
                <div class="welcome-msg">
                    <i class="fas fa-user-friends" style="font-size: 4rem; margin-bottom: 20px; display: block;"></i>
                    <h2>Find your peers</h2>
                    <p>Enter a user Name or user ID above to explore their profile and progress.</p>
                </div>
            </c:when>

            <c:otherwise>
                <c:forEach var="u" items="${searchResults}" varStatus="status">
                    <div class="user-card" style="animation-delay: ${status.index * 0.1}s">
                        <div style="display: flex; align-items: center; gap: 15px;">
                            <div style="width: 45px; height: 45px; background: #3b82f6; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;">
                                ${u.userName.substring(0,1).toUpperCase()}
                            </div>
                            <div>
                                <h3 style="margin: 0;">${u.userName}</h3>
                                <p style="margin: 0; font-size: 0.85rem; color: #94a3b8;">@${u.userId}</p>
                            </div>
                        </div>
                        <a href="viewProfile?userId=${u.userId}" class="view-btn">View Profile</a>
                    </div>
                </c:forEach>
                <c:if test="${empty searchResults}">
                    <p class="welcome-msg">No users found matching that query.</p>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>