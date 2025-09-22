<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate();%>
<!DOCTYPE html>
<html>
<head> <title>Logout</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f8fb;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            color: #2c3e50;
        }
        .message-box {
            background: #fff;
            padding: 30px 50px;
            border-radius: 10px;
            box-shadow: 0 0 15px #ccc;
            text-align: center;
        } </style>
    <script>
        // Redirect to login.jsp after 3 seconds
        setTimeout(function() {
            window.location.href = 'login.jsp';
        }, 3000);
    </script>
</head>
<body>
    <div class="message-box">
        <h2>You have been logged out successfully.</h2>
        <p>Redirecting to login page...</p>
    </div>l</body></html>
