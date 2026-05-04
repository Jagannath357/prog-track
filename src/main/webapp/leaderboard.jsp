<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Elite Leaderboard | ProgTrack</title>
    <link rel="stylesheet" href="css/leaderboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>

    <div class="container">
        <header>
            <h1><i class="fas fa-trophy"></i> Elite Board</h1>
            <p>Rankings calculated via SQL Window Functions</p>
        </header>

        <div class="leaderboard-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Developer</th>
                        <th>Total Points</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${leaderboard}">
                        <tr>
                            <td>
                                <!-- Using the 'rnk' value directly from the SQL query -->
                                <span class="rank-badge ${u.ranking == 1 ? 'first' : (u.ranking == 2 ? 'second' : (u.ranking == 3 ? 'third' : ''))}">
                                    <c:choose>
                                        <c:when test="${u.ranking == 1}"><i class="fas fa-crown"></i> 1</c:when>
                                        <c:otherwise>#${u.ranking}</c:otherwise>
                                    </c:choose>
                                </span>
                            </td>
                            <td>
                                <div class="user-cell">
                                    <div class="avatar">${u.userName.substring(0,1).toUpperCase()}</div>
                                    <span>${u.userName}</span>
                                </div>
                            </td>
                            <td>
                                <span class="score-tag">
                                    <i class="fas fa-bolt"></i> ${u.totalScore}
                                </span>
                            </td>
                            <td>
                                <a href="viewProfile?userId=${u.userId}" class="btn-view">View</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>