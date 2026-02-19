<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Premium Profile - TechStack</title>
    <style>
        body {
            background: #111;
            color: #ffd700;
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .profile-container {
            display: flex;
            flex-direction: row;
            max-width: 900px;
            margin: 40px auto;
            background: #1a1a1a;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.5);
            padding: 40px;
            align-items: flex-start;
        }
        .profile-image {
            flex: 0 0 160px;
            width: 160px;
            height: 160px;
            border-radius: 50%;
            overflow: hidden;
            border: 3px solid #ffd700;
            background: #222;
            margin-right: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .profile-image img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
        }
        .profile-details {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }
        .profile-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .user-name {
            font-size: 2.4rem;
            font-weight: 700;
            letter-spacing: 1px;
        }
        .profile-edit-group {
            display: flex;
            gap: 12px;
        }
        .edit-btn {
            background: #ffd700;
            color: #111;
            border: none;
            padding: 10px 18px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: box-shadow 0.2s;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
        }
        .edit-btn:hover {
            box-shadow: 0 0 0 4px #ffd70055;
        }
        .profile-description {
            margin-top: 24px;
            font-size: 1.12rem;
            line-height: 1.8;
            background: #181818;
            color: #ffd700;
            border-radius: 8px;
            padding: 22px;
        }

        /* Responsive design */
        @media (max-width: 650px) {
            .profile-container {
                flex-direction: column;
                padding: 20px;
            }
            .profile-image {
                margin: 0 auto 20px auto;
            }
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <div class="profile-image">
            <c:choose>
                <c:when test="${not empty user.profilePhotoPath}">
                    <img src="${user.profilePhotoPath}" alt="Profile Photo">
                </c:when>
                <c:otherwise>
                    <img src="/images/default-profile.png" alt="Default Photo">
                </c:otherwise>
            </c:choose>
        </div>
        <div class="profile-details">
            <div class="profile-header">
                <span class="user-name">${user.name}</span>
                <div class="profile-edit-group">
                    <a href="EditProfile" class="edit-btn">Edit Profile</a>
                    <a href="EditPhoto" class="edit-btn">Edit Photo</a>
                </div>
            </div>
            <div class="profile-description">
                <c:choose>
                    <c:when test="${not empty aboutMe.description}">
                        ${aboutMe.description}
                    </c:when>
                    <c:otherwise>
                        <em>No description provided yet.</em>
                    </c:otherwise>
                </c:choose>
                <br>
                <a href="EditAboutMe.jsp" class="edit-btn" style="margin-top:18px;">Edit About Me</a>
            </div>
        </div>
    </div>
</body>
</html>
