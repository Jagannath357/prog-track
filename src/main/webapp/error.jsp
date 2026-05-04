<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Error | ProgTrack</title>
    <style>
        body { background: #0f172a; color: white; display: flex; align-items: center; 
               justify-content: center; height: 100vh; font-family: sans-serif; overflow: hidden; }
        .error-box { text-align: center; animation: shake 0.5s ease-in-out infinite alternate; }
        h1 { font-size: 8rem; margin: 0; color: #ef4444; opacity: 0.2; position: absolute; 
             top: 50%; left: 50%; transform: translate(-50%, -50%); z-index: -1; }
        p { font-size: 1.2rem; color: #94a3b8; }
        .btn { display: inline-block; margin-top: 20px; padding: 12px 30px; background: #3b82f6; 
               color: white; text-decoration: none; border-radius: 8px; font-weight: bold; }
        
        @keyframes shake {
            from { transform: rotate(-1deg); }
            to { transform: rotate(1deg); }
        }
    </style>
</head>
<body>
    <h1>404</h1>
    <div class="error-box">
        <div style="font-size: 4rem;">⚠️</div>
        <h2>Something wrong happens.</h2>
        <p>This page doesn't exist or a parameter is missing.</p>
        <a href="dashboard.jsp" class="btn">Back to Safety</a>
    </div>
</body>
</html>