<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.List, com.progtrack.model.User, com.progtrack.dao.ActivityDAO" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Activities | PROG_TRACK</title>
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Midnight Slate Palette */
        :root {
            --bg-dark: #0f172a;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --glass-border: rgba(255, 255, 255, 0.1);
            --accent-blue: #3b82f6;
            --accent-cyan: #06b6d4;
            --text-main: #f8fafc;
            --text-dim: #94a3b8;
            --success: #10b981;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }
        
        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            /* Consistent Background */
            background: radial-gradient(circle at top right, #1e293b, var(--bg-dark));
            color: var(--text-main);
            padding: 20px;
            min-height: 100vh;
        }

        .container {
            max-width: 900px;
            margin: 40px auto;
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            padding: 40px;
            border-radius: 24px;
            border: 1px solid var(--glass-border);
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
        }

        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            border-bottom: 1px solid var(--glass-border);
            padding-bottom: 20px;
        }

        h2 { color: var(--accent-cyan); font-weight: 700; }

        .btn {
            padding: 12px 22px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-add { background: var(--accent-blue); color: white; }
        .btn-dash { background: rgba(255, 255, 255, 0.1); color: white; border: 1px solid var(--glass-border); }
        
        .btn:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 8px 20px rgba(59, 130, 246, 0.3); 
        }

        #form-container {
            display: none;
            background: rgba(0, 0, 0, 0.2);
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 35px;
            border: 1px solid var(--accent-blue);
            animation: slideDown 0.4s ease-out;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        #form-container h3 { margin-bottom: 20px; color: var(--accent-blue); }

        .form-group { margin-bottom: 20px; }
        
        label { 
            display: block; 
            margin-bottom: 8px; 
            font-weight: 600; 
            color: var(--text-dim);
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 1px;
        }

        input {
            width: 100%;
            padding: 12px;
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid var(--glass-border);
            border-radius: 8px;
            color: white;
            outline: none;
            transition: 0.3s;
        }
        
        input:focus { border-color: var(--accent-blue); }

        .display-section {
            border-top: 1px solid var(--glass-border);
            padding-top: 30px;
        }

        .display-section h3 { margin-bottom: 20px; color: var(--accent-cyan); }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            text-align: left;
            padding: 18px;
            border-bottom: 1px solid var(--glass-border);
        }

        th { 
            background: rgba(255, 255, 255, 0.05); 
            color: var(--accent-blue); 
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
        }

        tr:hover { background: rgba(255, 255, 255, 0.02); }

        .icon-box { color: var(--accent-cyan); margin-right: 8px; }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container">
    <div class="header-actions">
        <div>
            <button class="btn btn-add" onclick="toggleForm()">
                <i class="fas fa-plus-circle"></i> Add New Activity
            </button>
            <a href="dashboard.jsp" class="btn btn-dash">
                <i class="fas fa-th-large"></i> Dashboard
            </a>
        </div>
        <h2><i class="fas fa-user-circle icon-box"></i><%= currentUser.getUserName() %></h2>
    </div>

    <div id="form-container">
        <h3><i class="fas fa-tasks"></i> Define New Activity</h3>
        <form action="activity-entry" method="post">
            <div class="form-group">
                <label>Activity Name</label>
                <input type="text" name="activity_name" placeholder="e.g., Coding, Exercise..." required>
            </div>
            <div class="form-group">
                <label>Priority (1-10)</label>
                <input type="number" name="priority" min="1" max="10" placeholder="Importance level" required>
            </div>
            <button type="submit" class="btn btn-add" style="width: 100%; justify-content: center;">
                Save Activity
            </button>
        </form>
    </div>

    <div class="display-section">
        <h3><i class="fas fa-list-check"></i> Your Current Activities</h3>
        <table>
            <thead>
                <tr>
                    <th>Activity Name</th>
                    <th><i class="fas fa-star"></i> Priority</th>
                    <th><i class="fas fa-gem"></i> Base Value</th>
                </tr>
            </thead>
            <tbody>
                <%
                    ActivityDAO adao = new ActivityDAO();
                    ResultSet rs = adao.getActivitiesByUser(currentUser.getUserId());
                    boolean hasData = false;
                    if (rs != null) {
                        while(rs.next()) {
                            hasData = true;
                %>
                <tr>
                    <td><i class="fas fa-chevron-right icon-box" style="font-size: 0.7rem;"></i> <%= rs.getString("activity_name") %></td>
                    <td><span style="color: #fbbf24; font-weight: bold;"><%= rs.getInt("priority") %>/10</span></td>
                    <td><span style="color: var(--success); font-weight: bold;"><%= rs.getInt("value") %> pts</span></td>
                </tr>
                <%
                        }
                    }
                    if(!hasData) {
                %>
                <tr>
                    <td colspan="3" style="text-align: center; color: var(--text-dim); padding: 40px;">
                        No activities defined yet. Click "Add New Activity" to start tracking!
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script>
    function toggleForm() {
        var x = document.getElementById("form-container");
        if (x.style.display === "none" || x.style.display === "") {
            x.style.display = "block";
        } else {
            x.style.display = "none";
        }
    }
</script>

</body>
</html>