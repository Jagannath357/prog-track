<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.progtrack.model.User, com.progtrack.dao.*" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daily Progress | PROG_TRACK</title>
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
            font-family: 'Segoe UI', sans-serif; 
            background: radial-gradient(circle at top right, #1e293b, var(--bg-dark));
            color: var(--text-main);
            min-height: 100vh;
            padding: 20px; 
        }

        .container { 
            max-width: 1000px; 
            margin: 40px auto; 
            background: var(--glass-bg); 
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            padding: 40px; 
            border-radius: 24px; 
            border: 1px solid var(--glass-border);
            box-shadow: 0 20px 50px rgba(0,0,0,0.3); 
        }

        .header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 30px; 
            border-bottom: 1px solid var(--glass-border); 
            padding-bottom: 20px; 
        }

        .header h2 {
            color: var(--accent-cyan);
            font-size: 1.8rem;
            letter-spacing: 0.5px;
        }

        .btn-group { display: flex; gap: 15px; }
        
        .btn { 
            padding: 12px 25px; 
            border: none; 
            border-radius: 10px; 
            cursor: pointer; 
            font-weight: 600; 
            transition: all 0.3s ease; 
            text-decoration: none; 
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-add { background: var(--accent-blue); color: white; }
        .btn-dash { background: rgba(255, 255, 255, 0.1); color: white; border: 1px solid var(--glass-border); }
        
        .btn:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 5px 15px rgba(59, 130, 246, 0.3); 
        }

        #entry-form-div { 
            display: none; 
            background: rgba(0, 0, 0, 0.2); 
            padding: 25px; 
            border-radius: 15px; 
            margin-bottom: 30px; 
            border: 1px solid var(--accent-blue);
            animation: fadeIn 0.4s ease-out; 
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        #entry-form-div h4 {
            margin-bottom: 15px;
            color: var(--accent-blue);
        }

        label {
            font-size: 0.85rem;
            color: var(--text-dim);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-control { 
            width: 100%; 
            padding: 12px; 
            margin: 10px 0 20px; 
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid var(--glass-border); 
            border-radius: 8px; 
            color: white;
            outline: none;
        }

        .form-control:focus {
            border-color: var(--accent-blue);
        }

        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        
        th { 
            background: rgba(255, 255, 255, 0.05); 
            color: var(--accent-cyan); 
            padding: 18px;
            text-align: left;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        td { 
            padding: 18px; 
            text-align: left; 
            border-bottom: 1px solid var(--glass-border); 
            color: var(--text-main);
        }

        tr:hover {
            background: rgba(255, 255, 255, 0.02);
        }

        .today-tag { 
            background: var(--success); 
            color: white; 
            padding: 5px 12px; 
            border-radius: 50px; 
            font-size: 0.75rem; 
            margin-left: 10px;
            box-shadow: 0 0 10px rgba(16, 185, 129, 0.2);
        }

        .display-section h3 {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container">
    <div class="header">
        <h2><i class="fas fa-edit"></i> Daily Activity Log</h2>
        <div class="btn-group">
            <button class="btn btn-add" onclick="toggleEntryForm()">
                <i class="fas fa-plus"></i> Add Entry
            </button>
            <a href="dashboard.jsp" class="btn btn-dash">
                <i class="fas fa-chart-pie"></i> Dashboard
            </a>
        </div>
    </div>

    <div id="entry-form-div">
        <h4><i class="fas fa-pen-nib"></i> Update Today's Progress</h4>
        <form action="daily-progress-entry" method="post">
            <label>Select Activity</label>
            <select name="activity_name" class="form-control" required>
                <%
                    ActivityDAO adao = new ActivityDAO();
                    ResultSet rsAct = adao.getActivitiesByUser(user.getUserId());
                    while(rsAct != null && rsAct.next()) {
                %>
                    <option value="<%= rsAct.getString("activity_name") %>"><%= rsAct.getString("activity_name") %></option>
                <% } %>
            </select>
            
            <label>Hours Spent</label>
            <input type="number" step="0.5" name="hours" class="form-control" placeholder="e.g. 2.5" required>
            
            <button type="submit" class="btn btn-add" style="width: 100%; justify-content: center;">
                Submit Progress
            </button>
        </form>
    </div>

    <div class="display-section">
        <h3><i class="fas fa-list-ul"></i> Today's Entries <span class="today-tag">Live Progress</span></h3>
        <table>
            <thead>
                <tr>
                    <th><i class="fas fa-tasks"></i> Activity</th>
                    <th><i class="fas fa-clock"></i> Hours spent</th>
                    <th><i class="fas fa-calendar-day"></i> Date</th>
                </tr>
            </thead>
            <tbody>
                <%
                    ProgressDAO pdao = new ProgressDAO();
                    ResultSet rsProg = pdao.getTodaysProgress(user.getUserId());
                    boolean hasData = false;
                    if (rsProg != null) {
                        while(rsProg.next()) {
                            hasData = true;
                %>
                <tr>
                    <td><%= rsProg.getString("activity_name") %></td>
                    <td><span style="color: var(--accent-cyan); font-weight: bold;"><%= rsProg.getFloat("hours") %> hrs</span></td>
                    <td style="color: var(--text-dim);"><%= rsProg.getDate("date") %></td>
                </tr>
                <%
                        }
                    }
                    if(!hasData) {
                %>
                <tr>
                    <td colspan="3" style="text-align: center; color: var(--text-dim); padding: 40px;">
                        No progress recorded for today. Click "Add Entry" to begin!
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script>
    function toggleEntryForm() {
        var div = document.getElementById("entry-form-div");
        div.style.display = (div.style.display === "none" || div.style.display === "") ? "block" : "none";
    }
</script>

</body>
</html>