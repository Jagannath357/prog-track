<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PROG_TRACK | Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)), 
                        url('https://images.unsplash.com/photo-1497215728101-856f4ea42174?q=80&w=2070');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .login-card {
            background: #fff;
            width: 90%;
            max-width: 400px;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            text-align: center;
        }
        .signup-link{
        		margin: 10px auto;
        }
        .welcome-msg {
            color: #2c3e50;
            margin-bottom: 30px;
        }
        .welcome-msg h1 { font-size: 2rem; margin-bottom: 10px; }
        .welcome-msg p { color: #7f8c8d; font-size: 0.9rem; }
        .input-box { margin-bottom: 20px; text-align: left; }
        label { display: block; margin-bottom: 8px; font-weight: 600; color: #34495e; }
        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #dcdde1;
            border-radius: 8px;
            outline: none;
            transition: 0.3s;
        }
        input:focus { border-color: #2c3e50; box-shadow: 0 0 8px rgba(44, 62, 80, 0.2); }
        .login-btn {
            width: 100%;
            padding: 12px;
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .login-btn:hover { background: #34495e; transform: translateY(-2px); }
        @media (max-width: 480px) { .login-card { padding: 30px 20px; } }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="welcome-msg">
            <h1>Welcome Back</h1>
            <p>Please enter your credentials to access your dashboard</p>
        </div>
        <form action="login" method="post">
            <div class="input-box">
                <label>User ID</label>
                <input type="text" name="user_id" required placeholder="Enter your ID">
            </div>
            <div class="input-box">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Enter your password">
            </div>
            <div class="signup-link">Doesn't have an account?&nbsp;&nbsp;<a href="signup.jsp">SignUp</a></div>
            <button type="submit" class="login-btn">Login</button>
        </form>
        <div style="margin-top: 30px; text-align: center;">
            <a href="${pageContext.request.contextPath}" style="color: #94a3b8; text-decoration: none; font-size: 0.9rem;">
                <i class="fas fa-arrow-left"></i> Back to Home
            </a>
        </div>
    </div>
</body>
</html>