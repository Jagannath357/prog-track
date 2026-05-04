<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ProgTrack | Master Your Progress</title>
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        
        :root {
            --bg-dark: #0f172a;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --glass-border: rgba(255, 255, 255, 0.1);
            --accent-blue: #3b82f6;
            --accent-cyan: #06b6d4;
            --text-main: #f8fafc;
            --text-dim: #94a3b8;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            line-height: 1.6;
            /* Consistent Background with Leaderboard and Profile */
            background: radial-gradient(circle at top right, #1e293b, var(--bg-dark));
            color: var(--text-main);
            scroll-behavior: smooth;
        }

        /* --- Hero Section --- */
        .hero {
            height: 100vh;
            background: linear-gradient(rgba(15, 23, 42, 0.8), rgba(15, 23, 42, 0.8)), 
                        url('https://images.unsplash.com/photo-1484417894907-623942c8ee29?q=80&w=2064');
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 0 20px;
        }

        .hero h1 { 
            font-size: 3.5rem; 
            margin-bottom: 20px; 
            background: linear-gradient(to right, var(--accent-blue), var(--accent-cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        .hero p { font-size: 1.2rem; max-width: 700px; margin-bottom: 30px; color: var(--text-dim); }

        .btn-start {
            padding: 15px 40px;
            background: var(--accent-blue);
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 50px;
            transition: 0.4s;
            border: 2px solid var(--accent-blue);
            box-shadow: 0 10px 20px rgba(59, 130, 246, 0.3);
        }

        .btn-start:hover {
            background: transparent;
            color: var(--accent-blue);
            transform: translateY(-3px);
            box-shadow: 0 15px 25px rgba(59, 130, 246, 0.4);
        }

        /* --- About Section --- */
        .about {
            display: flex;
            padding: 100px 5%;
            align-items: center;
            gap: 50px;
            flex-wrap: wrap;
            max-width: 1200px;
            margin: 0 auto;
        }

        .about-text { flex: 1; min-width: 300px; }
        .about-text h2 { 
            font-size: 2.5rem; 
            margin-bottom: 20px; 
            color: var(--accent-cyan); 
            border-left: 5px solid var(--accent-blue);
            padding-left: 20px;
        }
        .about-text p { color: var(--text-dim); font-size: 1.1rem; }

        /* --- Features --- */
        .features {
            padding: 100px 5%;
            text-align: center;
        }

        .features h2 { font-size: 2.5rem; margin-bottom: 10px; color: #fff; }
        .features p.intro { max-width: 800px; margin: 0 auto 50px; font-size: 1.1rem; color: var(--text-dim); }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .f-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            padding: 50px 30px;
            border-radius: 20px;
            transition: 0.4s;
            border: 1px solid var(--glass-border);
        }

        .f-card i {
            font-size: 3rem;
            margin-bottom: 20px;
            color: var(--accent-blue);
        }

        .f-card h3 { margin-bottom: 15px; font-size: 1.4rem; color: #fff; }
        .f-card p { color: var(--text-dim); }

        .f-card:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: translateY(-10px);
            border-color: var(--accent-cyan);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        /* --- Contact & Social --- */
        .contact {
            padding: 100px 5%;
            text-align: center;
        }

        .contact h2 { font-size: 2.5rem; margin-bottom: 15px; }

        .social-links {
            margin-top: 40px;
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .social-links a {
            text-decoration: none;
            color: var(--text-main);
            background: var(--glass-bg);
            padding: 12px 25px;
            border: 1px solid var(--glass-border);
            border-radius: 12px;
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .social-links a:hover {
            background: var(--accent-blue);
            border-color: var(--accent-blue);
            transform: scale(1.05);
        }

        /* --- Footer --- */
        footer {
            background: rgba(0, 0, 0, 0.3);
            color: var(--text-dim);
            padding: 50px 5%;
            text-align: center;
            border-top: 1px solid var(--glass-border);
        }

        /* --- Responsive --- */
        @media (max-width: 768px) {
            .hero h1 { font-size: 2.5rem; }
            .about { flex-direction: column; text-align: center; }
            .about-text h2 { border-left: none; padding-left: 0; }
        }
    </style>
</head>
<body>

    <%@ include file="navbar.jsp" %>

    <header class="hero">
        <h1>Transform Your Learning Journey</h1>
        <p>Analyze your daily activities, calculate performance scores, and reach your academic peak with our intelligent tracking system.</p>
        <a href="signup.jsp" class="btn-start">Let's get started <i class="fas fa-arrow-right"></i></a>
    </header>

    <section class="about" id="about">
        <div class="about-text">
            <h2><i class="fas fa-info-circle"></i> About ProgTrack</h2>
            <p>ProgTrack is a dynamic web application designed for students who value their time. We provide a normalized database architecture that stores your progress securely while our priority-based algorithms quantify your daily efforts into actionable insights.</p>
        </div>
    </section>

    <section class="features">
        <h2>Powerful Features</h2>
        <p class="intro">Everything you need to stay ahead of your schedule and visualize your growth over time.</p>
        <div class="feature-grid">
            <div class="f-card">
                <i class="fas fa-chart-pie"></i>
                <h3>Priority Scoring</h3>
                <p>Weightage based score calculation ensuring your important tasks impact your growth the most.</p>
            </div>
            <div class="f-card">
                <i class="fas fa-desktop"></i>
                <h3>Dynamic Dashboard</h3>
                <p>Real-time performance visualization with interactive charts and historical data lookup.</p>
            </div>
            <div class="f-card">
                <i class="fas fa-trending-up"></i>
                <h3>Trend Analysis</h3>
                <p>Detailed Weekly and Monthly reports to help you identify patterns in your productivity.</p>
            </div>
        </div>
    </section>

    <section class="contact">
        <h2>Ready to level up?</h2>
        <p style="color: var(--text-dim);">Join hundreds of students today and start tracking your success.</p>
        <a href="signup.jsp" class="btn-start" style="display:inline-block; margin-top:30px;">Let's get started</a>
        
        <div class="social-links">
            <a href="#"><i class="fab fa-twitter"></i> Twitter</a>
            <a href="#"><i class="fab fa-linkedin"></i> LinkedIn</a>
            <a href="#"><i class="fab fa-facebook"></i> Facebook</a>
            <a href="#"><i class="fab fa-instagram"></i> Instagram</a>
            <a href="#"><i class="fab fa-github"></i> GitHub</a>
        </div>
    </section>

    <footer>
        <p>&copy; 2026 ProgTrack. All rights reserved.</p>
        <p style="font-size: 0.8rem; margin-top: 10px; color: #64748b;">Built with Java, JSP, and MySQL</p>
    </footer>

</body>
</html>