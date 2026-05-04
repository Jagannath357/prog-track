<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PROG_TRACK | Sign Up</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://images.unsplash.com/photo-1434031215662-72ee337caef7?q=80&w=2070');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        .main-container {
            background: #fff;
            display: flex;
            width: 100%;
            max-width: 1000px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        }
        .welcome-box {
            background: #2c3e50;
            color: white;
            flex: 1;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .login-link{
        		margin: 10px auto;
        }
        .welcome-box h1 {
            font-size: 2.5rem;
            margin-bottom: 20px;
        }
        .form-box {
            flex: 1.5;
            padding: 40px;
            background: #ffffff;
        }
        .form-box h2 {
            color: #2c3e50;
            margin-bottom: 25px;
            text-align: center;
        }
        .input-group {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }
        .field {
            flex: 1;
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-size: 0.9rem;
            font-weight: bold;
        }
        input[type="text"], 
        input[type="password"], 
        input[type="email"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            outline: none;
        }
        input:focus {
            border-color: #2c3e50;
        }
        .gender-group {
            margin: 15px 0;
        }
        .radio-options {
            display: flex;
            gap: 20px;
            margin-top: 5px;
        }
        .submit-btn {
            width: 100%;
            padding: 12px;
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            transition: background 0.3s;
        }
        .submit-btn:hover {
            background: #34495e;
        }
        @media (max-width: 768px) {
            .main-container {
                flex-direction: column;
            }
            .welcome-box {
                padding: 30px;
            }
            .input-group {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>

<div class="main-container">
    <div class="welcome-box">
        <h1>Welcome!</h1>
        <p>Step into excellence. Track your progress and achieve your goals with PROG_TRACK.</p>
    </div>
    <div class="form-box">
        <h2>Create Account</h2>
        <form action="signup" method="post">
            <div class="input-group">
                <div class="field">
                    <label>User ID</label>
                    <input type="text" name="user_id" required>
                </div>
                <div class="field">
                    <label>User Name</label>
                    <input type="text" name="user_name" required>
                </div>
            </div>

            <div class="input-group">
                <div class="field">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>
                <div class="field">
                    <label>Confirm Password</label>
                    <input type="password" name="re_password" required>
                </div>
            </div>

            <div class="field">
                <label>Email Address</label>
                <input type="email" name="email" required>
            </div>

            <div class="field">
                <label>College Name</label>
                <input type="text" name="college_name" required>
            </div>

            <div class="gender-group">
                <label>Gender</label>
                <div class="radio-options">
                    <label><input type="radio" name="gender" value="Male" required> Male</label>
                    <label><input type="radio" name="gender" value="Female"> Female</label>
                    <label><input type="radio" name="gender" value="Other"> Other</label>
                </div>
            </div>
            <div class="login-link">Already have an account?&nbsp;&nbsp;<a href="login.jsp">Login</a></div>

            <button type="submit" class="submit-btn">Sign Up</button>
        </form>
        <div style="margin-top: 30px; text-align: center;">
            <a href="${pageContext.request.contextPath}" style="color: #94a3b8; text-decoration: none; font-size: 0.9rem;">
                <i class="fas fa-arrow-left"></i> Back to Home
            </a>
        </div>
    </div>
</div>

</body>
</html>