<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Font Awesome for Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    .nav-hover-icon:hover {
        color: #3b82f6 !important;
        transform: scale(1.1);
        transition: 0.3s;
    }
    .profile-circle:hover {
        background: rgba(59, 130, 246, 0.2) !important;
        border-color: #60a5fa !important;
        transition: 0.3s;
    }
</style>

<nav style="background: #0f172a; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid rgba(255,255,255,0.1); font-family: 'Segoe UI', sans-serif; position: sticky; top: 0; z-index: 1000;">
    
    <!-- Left Side: Logo -->
    <a href="${pageContext.request.contextPath}/index.jsp" style="text-decoration: none;">
        <span style="font-size: 1.5rem; font-weight: 800; color: #3b82f6; letter-spacing: -1px;">ProgTrack</span>
    </a>
    
    <!-- Right Side: Navigation Links -->
    <div style="display: flex; gap: 25px; align-items: center;">
        
        <!-- Search Button (Redirects to /search) -->
        <a href="search" class="nav-hover-icon" title="Search Users" style="color: #cbd5e1; text-decoration: none; font-size: 1.1rem; display: flex; align-items: center;">
            <i class="fas fa-search"></i>
        </a>

        <a href="${pageContext.request.contextPath}" style="color: #cbd5e1; text-decoration: none; font-size: 0.9rem; font-weight: 500;" class="nav-hover-icon">Home</a>
        
        <c:if test="${not empty sessionScope.currentUser}">
        		<a href="activity_entry.jsp" style="color: #cbd5e1; text-decoration: none; font-size: 0.9rem; font-weight: 500;" class="nav-hover-icon">Activities</a>
            <a href="daily_progress_entry.jsp" style="color: #cbd5e1; text-decoration: none; font-size: 0.9rem; font-weight: 500;" class="nav-hover-icon">Daily Entry</a>
            <a href="dashboard.jsp" style="color: #cbd5e1; text-decoration: none; font-size: 0.9rem; font-weight: 500;" class="nav-hover-icon">Dashboard</a>
        </c:if>
        
        <a href="leaderboard" style="color: #cbd5e1; text-decoration: none; font-size: 0.9rem; font-weight: 500;" class="nav-hover-icon">Leaderboard</a>

        <c:choose>
            <c:when test="${not empty sessionScope.currentUser}">
                <div style="display: flex; align-items: center; gap: 15px;">
                    <!-- User Greeting and Profile Icon -->
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <span style="color: #cbd5e1; font-size: 0.85rem; font-weight: 500;">Hi, ${sessionScope.currentUser.userName}</span>
                        
                        <!-- Clickable Profile Icon (Redirects to /profile) -->
                        <a href="profile" title="View Profile" style="text-decoration: none;">
                            <div class="profile-circle" style="width: 35px; height: 35px; border-radius: 50%; background: rgba(59, 130, 246, 0.1); border: 1px solid #3b82f6; display: flex; align-items: center; justify-content: center; color: #3b82f6;">
                                <i class="fas fa-user" style="font-size: 1rem;"></i>
                            </div>
                        </a>
                    </div>
                    
                    <a href="logout" style="background: #ef4444; color: white; text-decoration: none; padding: 8px 18px; border-radius: 8px; font-size: 0.8rem; font-weight: bold; transition: 0.3s;" onmouseover="this.style.background='#dc2626'" onmouseout="this.style.background='#ef4444'">
                        Logout
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <a href="login.jsp" style="background: #3b82f6; color: white; text-decoration: none; padding: 8px 18px; border-radius: 8px; font-size: 0.8rem; font-weight: bold; transition: 0.3s;" onmouseover="this.style.background='#2563eb'" onmouseout="this.style.background='#3b82f6'">
                    Login
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>