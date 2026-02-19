<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.techstack.model.User" %>

<%
    User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body {
            background-color: #000;
            color: #FFD700;
            font-family: 'Poppins', sans-serif;
            padding: 30px;
        }
        .profile-container {
            width: 50%;
            margin: auto;
            background: rgba(255, 255, 255, 0.05);
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 0 10px rgba(255, 215, 0, 0.4);
        }
        h1 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }
        input {
            width: 100%;
            padding: 8px;
            margin-top: 4px;
            border-radius: 8px;
            border: 1px solid #FFD700;
            background: transparent;
            color: #FFD700;
        }
        input[readonly] {
            background: #222;
            color: #aaa;
        }
        .btn {
            display: block;
            margin: 20px auto 0 auto;
            padding: 10px 20px;
            background: #FFD700;
            color: black;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn:hover {
            background: #e6c200;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <h1>My Profile</h1>
        <form action="updateProfile" method="post">
            <label>Name</label>
            <input type="text" name="name" value="<c:out value='${user.name}'/>" required />

            <label>Username</label>
            <input type="text" name="username" value="<c:out value='${user.username}'/>" readonly />

            <label>Email</label>
            <input type="email" name="email" value="<c:out value='${user.email}'/>" required/>

            <label>Phone Number</label>
            <input type="text" name="phoneNumber" value="<c:out value='${user.phoneNumber}'/>" required />

            <label>LinkedIn Profile</label>
            <input type="text" name="linkedIn" value="<c:out value='${user.linkedIn}'/>" required/>

            <label>Location</label>
            <input type="text" name="location" value="<c:out value='${user.location}'/>" required/>

           

            <button type="submit" class="btn">Update Profile</button>
        </form>
    </div>
</body>
</html>
