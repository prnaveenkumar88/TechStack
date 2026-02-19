<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.techstack.model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit About Me - TechStack</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #111;
            color: #fffbea;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 40px;
            background-color: #111;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar-left {
            font-size: 20px;
            font-weight: 600;
        }

        .navbar-center a,
        .navbar-profile {
            margin: 0 15px;
            text-decoration: none;
            color: white;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .navbar-center a:hover,
        .navbar-profile:hover {
            color: #FFD700;
        }

        .navbar-right {
            display: flex;
            align-items: center;
        }

        .navbar-profile {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .profile-icon {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #FFD700;
        }

        /* Profile Container */
        .profile-container {
            max-width: 1100px;
            margin: 60px auto;
            background: #181818;
            border-radius: 20px;
            box-shadow: 0 10px 35px 5px #ffd70036;
            padding: 40px;
            display: grid;
            grid-template-columns: 320px 1fr;
            grid-gap: 28px;
        }

        .photo-box {
            grid-row: 1 / 3;
            background: #222;
            border-radius: 16px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px #0008;
        }
        .photo-box img {
            width: 100%;
            height: 320px;
            object-fit: cover;
        }
        .edit-photo {
            margin: 14px 0;
        }
        .edit-photo a {
            color: #14120d;
            background: linear-gradient(90deg, #ffd700, #fffbe2);
            padding: 8px 18px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            box-shadow: 0 4px 14px #ffd70080;
            transition: 0.2s;
        }
        .edit-photo a:hover {
            filter: brightness(1.1);
            letter-spacing: 1px;
        }

        .user-name {
            font-size: 2.6rem;
            font-weight: 900;
            color: #ffd700;
            text-shadow: 0 1px 12px #fff7;
            margin-bottom: 10px;
        }

        .contact-box {
            background: #1f1f12;
            border-left: 6px solid #ffd700;
            border-radius: 12px;
            padding: 22px 28px;
            font-size: 1.15rem;
            color: #fffbea;
            line-height: 1.6;
            box-shadow: 0 1px 14px #ffd70033;
        }
        .contact-box b {
            color: #ffd700;
        }

        /* Editable About Section */
        .about-box {
            grid-column: 1 / 3;
            background: #1f1f12;
            border-radius: 12px;
            padding: 26px;
            border-top: 6px solid #ffd700;
            box-shadow: 0 1px 14px #ffd70033;
        }
        textarea {
            width: 100%;
            height: 180px;
            border: none;
            outline: none;
            background: #222;
            color: #fffbea;
            font-size: 1rem;
            padding: 14px;
            border-radius: 10px;
            resize: none;
            box-shadow: 0 4px 14px #0008;
        }

        .button-group {
            margin-top: 24px;
            display: flex;
            gap: 18px;
        }
        .button-link {
            background: linear-gradient(92deg, #ffd700 70%, #fffbe2 100%);
            color: #14120d;
            padding: 12px 28px;
            border-radius: 10px;
            font-weight: 800;
            font-size: 1.05rem;
            text-decoration: none;
            box-shadow: 0 6px 22px #ffd70065;
            cursor: pointer;
            transition: 0.2s;
            border: none;
        }
        .button-link:hover {
            filter: brightness(1.1);
            letter-spacing: 1.5px;
        }

        @media (max-width: 900px) {
            .profile-container {
                grid-template-columns: 1fr;
            }
            .photo-box img {
                height: 250px;
            }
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
            <a href="login" class="navbar-profile">
                <c:choose>
                    <c:when test="${not empty user and user.id ne null}">
                        <img src="profilePhoto" alt="Profile" class="profile-icon" />
                    </c:when>
                    <c:otherwise>
                        <img src="/images/default-profile.png" alt="Profile" class="profile-icon" />
                    </c:otherwise>
                </c:choose>
                Profile
            </a>
        </div>
    </div>

    <!-- Profile Content -->
    <form action="UpdateAboutMe" method="post">
        <div class="profile-container">
            <!-- Profile Photo -->
            <div class="photo-box">
                <c:choose>
                    <c:when test="${not empty user and user.id ne null}">
                        <img src="profilePhoto" alt="Profile Photo" />
                    </c:when>
                    <c:otherwise>
                        <img src="/images/default-profile.png" alt="Default Photo" />
                    </c:otherwise>
                </c:choose>
                <div class="edit-photo">
                    <a href="EditPhoto">Edit Photo</a>
                </div>
            </div>

            <!-- Name -->
            <div>
                <div class="user-name">
                    <c:out value="${user != null ? user.name : 'Guest'}"/>
                </div>

                <!-- Contact Info -->
                <div class="contact-box">
                    <p><b>Email:</b> <c:out value="${user != null ? user.email : ''}"/></p>
                    <p><b>Phone:</b> <c:out value="${user != null ? user.phoneNumber : ''}"/></p>
                </div>
            </div>

            <!-- Editable About Section -->
            <div class="about-box">
                <textarea name="description" placeholder="Write about yourself..."><c:out value="${aboutMe != null ? user.description : ''}"/></textarea>
                <div class="button-group">
                    <button type="submit" class="button-link">Update About Me</button>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
