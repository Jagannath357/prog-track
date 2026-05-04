<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.progtrack.model.*, com.progtrack.dao.*" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    ProgressDAO dao = new ProgressDAO();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | PROG_TRACK</title>
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Midnight Slate & Electric Blue Palette */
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
            /* Matching Leaderboard/Profile Background */
            background: radial-gradient(circle at top right, #1e293b, var(--bg-dark));
            color: var(--text-main); 
            line-height: 1.6; 
            min-height: 100vh;
        }

        /* Layout Sections */
        section { padding: 40px 5%; max-width: 1200px; margin: 0 auto; }

        /* Glassmorphism Card Styling */
        .card { 
            background: var(--glass-bg); 
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            padding: 30px; 
            border-radius: 20px; 
            border: 1px solid var(--glass-border);
            margin-bottom: 25px; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            transition: transform 0.3s ease, background 0.3s ease; 
        }
        
        .card:hover {
            background: rgba(255, 255, 255, 0.05);
            transform: translateY(-5px);
        }
        
        /* Typography */
        h2 { 
            margin-bottom: 25px; 
            border-left: 4px solid var(--accent-blue); 
            padding-left: 15px; 
            font-size: 1.4rem; 
            color: var(--accent-cyan);
            letter-spacing: 0.5px;
        }
        
        h3 { 
            margin-bottom: 15px; 
            color: var(--text-dim); 
            font-weight: 500; 
            text-transform: uppercase;
            font-size: 0.9rem;
            letter-spacing: 1px;
        }
        
        /* Performance Components */
        .today-score-container { 
            text-align: center; 
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.1), rgba(6, 182, 212, 0.1));
            border: 1px solid rgba(59, 130, 246, 0.3);
        }
        
        .today-score { 
            font-size: 5rem; 
            font-weight: 900; 
            color: var(--success); 
            text-shadow: 0 0 20px rgba(16, 185, 129, 0.3);
        }
        
        /* Responsive Grid */
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 30px; }
        .mini-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(140px, 1fr)); gap: 15px; margin-top: 10px; }
        
        /* Data Item Components */
        .data-item { 
            background: rgba(255, 255, 255, 0.05); 
            padding: 15px; 
            border-radius: 12px; 
            border: 1px solid var(--glass-border);
            border-bottom: 3px solid var(--accent-blue); 
            font-size: 0.95rem; 
            transition: 0.2s;
        }
        
        .data-item:hover { background: rgba(255, 255, 255, 0.1); }
        .data-item strong { color: var(--text-main); display: block; margin-bottom: 5px; }

        /* Forms & Search Components */
        .search-box { display: flex; gap: 15px; flex-wrap: wrap; }
        input { 
            padding: 12px 18px; 
            border-radius: 10px; 
            border: 1px solid var(--glass-border); 
            background: rgba(15, 23, 42, 0.6);
            color: white;
            outline: none; 
            transition: 0.3s;
        }
        input:focus { border-color: var(--accent-blue); box-shadow: 0 0 10px rgba(59, 130, 246, 0.3); }

        button { 
            padding: 12px 25px; 
            border-radius: 10px; 
            background: var(--accent-blue); 
            color: white; 
            cursor: pointer; 
            font-weight: 700; 
            border: none; 
            transition: all 0.3s ease;
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 1px;
        }
        button:hover { background: #2563eb; transform: scale(1.05); box-shadow: 0 5px 15px rgba(59, 130, 246, 0.4); }

        #dateResult, #monthResult { margin-top: 20px; padding: 15px; background: rgba(0, 0, 0, 0.2); border-radius: 10px; font-style: italic; color: var(--text-dim); }

        @media (max-width: 768px) {
            .today-score { font-size: 3.5rem; }
            section { padding: 20px 5%; }
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<section>
    <!-- Today's Score -->
    <div class="card today-score-container">
        <h3>Today's Performance Score</h3>
        <div class="today-score"><%= dao.getTodayScore(user.getUserId()) %></div>
    </div>

    <!-- Weekly and Monthly Overview -->
    <div class="grid">
        <div class="card">
            <h2><i class="fas fa-calendar-week"></i> Current Week</h2>
            <div class="mini-grid">
                <% 
                    List<ScoreData> weeklyList = dao.getWeeklyData(user.getUserId());
                    if(weeklyList.isEmpty()) { out.print("<p style='color:var(--text-dim)'>No data recorded.</p>"); }
                    for(ScoreData s : weeklyList) { 
                %>
                    <div class="data-item">
                        <strong><%= s.getLabel() %></strong><%= s.getScore() %> pts
                    </div>
                <% } %>
            </div>
        </div>
        
        <div class="card">
            <h2><i class="fas fa-chart-line"></i> Monthly Progress</h2>
            <div class="mini-grid">
                <% 
                    List<ScoreData> monthlyWeeks = dao.getMonthlyWeeksData(user.getUserId());
                    for(ScoreData s : monthlyWeeks) { 
                %>
                    <div class="data-item" style="border-bottom-color: var(--success);">
                        <strong><%= s.getLabel() %></strong><%= s.getScore() %> pts
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Yearly Breakdown -->
    <div class="card">
        <h2><i class="fas fa-history"></i> Yearly Performance</h2>
        <div class="mini-grid">
            <% 
                List<ScoreData> yearlyList = dao.getYearlyMonthlyData(user.getUserId());
                for(ScoreData m : yearlyList) { 
            %>
                <div class="data-item" style="border-bottom-color: #f1c40f;">
                    <strong><%= m.getLabel() %></strong><%= m.getScore() %> pts
                </div>
            <% } %>
        </div>
    </div>

    <!-- Lookup Tools -->
    <div class="grid">
        <div class="card">
            <h2><i class="fas fa-search"></i> Custom Date Lookup</h2>
            <div class="search-box">
                <input type="date" id="searchDate">
                <button onclick="fetchDateData()">Show Details</button>
            </div>
            <div id="dateResult">Select a date to view statistics.</div>
        </div>

        <div class="card">
            <h2><i class="fas fa-search-plus"></i> Custom Month Lookup</h2>
            <div class="search-box">
                <input type="month" id="searchMonth">
                <button onclick="fetchMonthData()">Search Month</button>
            </div>
            <div id="monthResult">Select a month to view statistics.</div>
        </div>
    </div>
</section>

<script>
// AJAX for Date Lookup
function fetchDateData() {
    const date = document.getElementById('searchDate').value;
    if(!date) return alert("Please select a date");
    
    document.getElementById('dateResult').innerHTML = "<i class='fas fa-spinner fa-spin'></i> Loading...";
    fetch('fetch-data?type=date&date=' + date)
        .then(response => response.text())
        .then(data => {
            document.getElementById('dateResult').innerHTML = data;
        });
}

// AJAX for Month Lookup
function fetchMonthData() {
    const monthVal = document.getElementById('searchMonth').value;
    if(!monthVal) return alert("Please select a month");
    
    const parts = monthVal.split("-");
    const year = parts[0];
    const month = parts[1];

    document.getElementById('monthResult').innerHTML = "<i class='fas fa-spinner fa-spin'></i> Loading...";
    fetch('fetch-data?type=month&year=' + year + '&month=' + month)
        .then(response => response.text())
        .then(data => {
            document.getElementById('monthResult').innerHTML = data;
        });
}
</script>

</body>
</html>