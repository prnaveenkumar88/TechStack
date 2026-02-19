<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechStack - Login</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet">

<style>
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        background-color: #111;
        color: white;
    }

    /* Navbar */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        background-color: #111;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }

    .navbar-left {
        font-size: 20px;
        font-weight: 600;
    }

    .navbar-center a {
        margin: 0 15px;
        text-decoration: none;
        color: white;
        font-weight: 500;
        transition: color 0.3s ease;
    }

    .navbar-center a:hover {
        color: #FFD700;
    }

    .navbar-right {
        display: flex;
        align-items: center;
    }

    .role-btn {
        padding: 8px 18px;
        font-weight: bold;
        border-radius: 20px;
        cursor: pointer;
        margin-right: 10px;
        text-decoration: none;
        font-size: 14px;
        border: 1px solid transparent;
        display: inline-block;
    }

    /* Active role styling */
    .active-role {
        background-color: #FFD700;
        color: black;
        border: none;
    }

    /* Inactive role styling */
    .inactive-role {
        background-color: transparent;
        color: white;
        border: 1px solid white;
    }

    /* Main content */
    .main-container {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 60px 100px;
        min-height: calc(100vh - 70px);
    }

    .text-section {
        flex: 1;
    }

    .text-section h1 {
        font-size: 50px;
        font-weight: 800;
        margin-bottom: 10px;
    }

    .text-section p {
        font-size: 16px;
        max-width: 400px;
        opacity: 0.8;
    }

    .form-section {
        flex: 1;
        background-color: #1a1a1a;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0px 10px 30px rgba(0,0,0,0.4);
    }

    .form-section h2 {
        margin-bottom: 15px;
        font-weight: 600;
    }

    /* Login page message */
    .login-message {
        margin-bottom: 20px;
        padding: 12px;
        border-radius: 8px;
        font-size: 14px;
        text-align: center;
        font-weight: 500;
    }

    .login-message.success {
        background-color: rgba(0, 255, 100, 0.1);
        color: #00ff6a;
        border: 1px solid #00ff6a;
    }

    .login-message.error {
        background-color: rgba(255, 0, 0, 0.1);
        color: #ff4d4d;
        border: 1px solid #ff4d4d;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group input {
        width: 100%;
        padding: 12px;
        font-size: 14px;
        border-radius: 8px;
        border: none;
        outline: none;
        background-color: #2a2a2a;
        color: white;
    }

    .login-btn {
        width: 100%;
        padding: 12px;
        background-color: #FFD700;
        border: none;
        color: black;
        font-weight: bold;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    .login-btn:hover {
        background-color: #e6c200;
    }

    .register-link {
        display: block;
        text-align: center;
        margin-top: 15px;
        color: #FFD700;
        text-decoration: none;
    }

    .register-link:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">TechStack</div>
    <div class="navbar-center">
        <a href="#">About</a>
        <a href="#">Product</a>
        <a href="#">Project</a>
        <a href="#">Contact</a>
    </div>
    <div class="navbar-right">
        <!-- Admin active by default -->
        <a href="login" class="role-btn active-role">Admin</a>
        <a href="viewlogin" class="role-btn inactive-role">Viewer</a>
    </div>
</div>

<!-- Main Content -->
<div class="main-container">
    <div class="text-section">
        <h1>WELCOME BACK</h1>
        <p>Login to your TechStack account to manage your projects and connect with the community.</p>
    </div>
    <div class="form-section">
        <h2>Login</h2>

        <% 
            String message = (String) session.getAttribute("LoginPageMessage");
            if (message != null) {
                String cssClass = (message.toLowerCase().contains("success")) ? "success" : "error";
        %>
            <div class="login-message <%= cssClass %>">
                <%= message %>
            </div>
        <%
                session.removeAttribute("LoginPageMessage");
            }
        %>

        <form action="reqTologin" method="post">
            <div class="form-group">
                <input type="text" name="usernameOrEmail" placeholder="Username or Email" required>
            </div>
            <div class="form-group">
                <input type="password" name="password" placeholder="Password" required>
            </div>
            <button type="submit" class="login-btn">Login</button>
        </form>
        <a href="register" class="register-link">Register New User</a>
    </div>
</div>

</body>
</html>
