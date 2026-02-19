<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechStack - Register User</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet">

<style>
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        background-color: #111;
        color: white;
    }
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        background-color: #111;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    .navbar-left { font-size: 20px; font-weight: 600; }
    .navbar-center a {
        margin: 0 15px; text-decoration: none; color: white;
        font-weight: 500; transition: color 0.3s ease;
    }
    .navbar-center a:hover { color: #FFD700; }
    .navbar-right { display: flex; align-items: center; }
    .role-btn {
        padding: 8px 18px; font-weight: bold; border-radius: 20px;
        cursor: pointer; margin-right: 10px; text-decoration: none;
        font-size: 14px; border: 1px solid transparent; display: inline-block;
    }
    .active-role { background-color: #FFD700; color: black; border: none; }
    .inactive-role { background-color: transparent; color: white; border: 1px solid white; }
    .main-container {
        display: flex; justify-content: space-between; align-items: center;
        padding: 60px 100px; min-height: calc(100vh - 70px);
    }
    .text-section { flex: 1; }
    .text-section h1 { font-size: 50px; font-weight: 800; margin-bottom: 10px; }
    .text-section p { font-size: 16px; max-width: 400px; opacity: 0.8; }
    .form-section {
        flex: 1; background-color: #1a1a1a; padding: 40px;
        border-radius: 15px; box-shadow: 0px 10px 30px rgba(0,0,0,0.4);
    }
    .form-section h2 { margin-bottom: 30px; font-weight: 600; }
    .form-group { margin-bottom: 20px; }
    .form-group input {
        width: 100%; padding: 12px; font-size: 14px;
        border-radius: 8px; border: none; outline: none;
        background-color: #2a2a2a; color: white;
    }
    .login-btn {
        width: 100%; padding: 12px; background-color: #FFD700;
        border: none; color: black; font-weight: bold; font-size: 16px;
        border-radius: 8px; cursor: pointer; transition: 0.3s;
    }
    .login-btn:hover { background-color: #e6c200; }
    .register-link {
        display: block; text-align: center; margin-top: 15px;
        color: #FFD700; text-decoration: none;
    }
    .register-link:hover { text-decoration: underline; }
    .message {
        background-color: rgba(255, 215, 0, 0.15);
        color: #FFD700;
        padding: 10px;
        border-radius: 8px;
        margin-bottom: 15px;
        font-size: 14px;
        text-align: center;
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
        <a href="register" class="role-btn inactive-role">Admin</a>
        <a href="register" class="role-btn active-role">Viewer</a>
    </div>
</div>

<!-- Main Content -->
<div class="main-container">
    <div class="text-section">
        <h1>JOIN TECHSTACK</h1>
        <p>Create an account to start collaborating, managing projects, and connecting with the community.</p>
    </div>
    <div class="form-section">
        <h2>Register User</h2>
        
        <!-- Display session message -->
        <%
            String registerMessage = (String) session.getAttribute("RegisterPageMessage");
            if (registerMessage != null) {
        %>
            <div class="message"><%= registerMessage %></div>
        <%
                session.removeAttribute("RegisterPageMessage");
            }
        %>
        
        <form action="registerUser" method="post">
            <div class="form-group">
                <input type="text" name="fullname" placeholder="Full Name" required>
            </div>
            <div class="form-group">
                <input type="email" name="email" placeholder="Email Address" required>
            </div>
            <div class="form-group">
                <input type="text" name="username" placeholder="Username" required>
            </div>
            <div class="form-group">
                <input type="password" name="password" placeholder="Password" required>
            </div>
            <div class="form-group">
                <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
            </div>
            <div class="form-group">
                <input type="text" name="phoneNumber" placeholder="Phone Number " required>
            </div>
            <div class="form-group">
                <input type="text" name="linkedin" placeholder="Enter your Linked In profile link" required>
            </div>
            <button type="submit" class="login-btn">Register</button>
        </form>
        <a href="login" class="register-link">Already have an account? Login</a>
    </div>
</div>

</body>
</html>
