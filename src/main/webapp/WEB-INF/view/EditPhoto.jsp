<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.techstack.model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile - TechStack</title>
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
        .navbar-left { font-size: 20px; font-weight: 600; }
        .navbar-center a,
        .navbar-profile {
            margin: 0 15px;
            text-decoration: none;
            color: white;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        .navbar-center a:hover,
        .navbar-profile:hover { color: #FFD700; }
        .navbar-right { display: flex; align-items: center; }

        /* Profile link in navbar */
        .navbar-profile { display: flex; align-items: center; gap: 8px; }
        .profile-icon {
            width: 28px; height: 28px;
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
            grid-template-rows: auto auto;
            grid-gap: 28px;
        }

        /* Profile photo box */
        .photo-box {
            grid-row: 1 / 3;
            background: #222;
            border-radius: 16px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            box-shadow: 0 4px 15px #0008;
            padding-bottom: 15px;
        }
        .photo-box img {
            width: 100%;
            height: 320px;
            object-fit: cover;
        }

        /* Buttons under photo */
        .photo-buttons {
            margin-top: 12px;
            display: flex;
            justify-content: space-between;
            width: 90%;
        }
        .small-btn {
            background: linear-gradient(90deg, #ffd700, #fffbe2);
            color: #14120d;
            padding: 6px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            font-size: 0.9rem;
            box-shadow: 0 2px 10px #ffd70070;
            transition: 0.2s;
        }
        .small-btn:hover {
            filter: brightness(1.1);
        }

        /* Name */
        .user-name {
            font-size: 2.6rem;
            font-weight: 900;
            color: #ffd700;
            text-shadow: 0 1px 12px #fff7;
            margin-bottom: 10px;
        }

        /* Contact info */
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
        .contact-box b { color: #ffd700; }

        /* About/Description */
        .about-box {
            grid-column: 1 / 3;
            background: #1f1f12;
            border-radius: 12px;
            padding: 26px;
            font-size: 1.15rem;
            color: #ffd700;
            line-height: 1.75;
            border-top: 6px solid #ffd700;
            box-shadow: 0 1px 14px #ffd70033;
        }
        .about-box em { color: #fffbe2; }

        /* Buttons */
        .button-group { margin-top: 24px; }
        .button-link {
            background: linear-gradient(92deg, #ffd700 70%, #fffbe2 100%);
            color: #14120d;
            padding: 12px 28px;
            border-radius: 10px;
            font-weight: 800;
            font-size: 1.05rem;
            text-decoration: none;
            box-shadow: 0 6px 22px #ffd70065;
            transition: 0.2s;
        }
        .button-link:hover {
            filter: brightness(1.1);
            letter-spacing: 1.5px;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .profile-container { grid-template-columns: 1fr; }
            .photo-box img { height: 250px; }
            .photo-buttons { width: 100%; }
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

            <!-- Two Small Buttons -->
            <div class="photo-buttons">
                <form action="updatePhoto" method="post" enctype="multipart/form-data" style="display:flex; justify-content:space-between; width:100%;">
                    <!-- Hidden file input -->
                    <input type="file" name="profilePhoto" id="chooseFile" accept="image/*" style="display:none;" required />

                    <!-- Choose triggers hidden input -->
                    <a href="#" class="small-btn" onclick="document.getElementById('chooseFile').click(); return false;">Choose</a>

                    <!-- Update submits form -->
                    <button type="submit" class="small-btn" style="border:none; cursor:pointer;">Update</button>
                </form>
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

            <!-- Buttons -->
            <div class="button-group">
                <a href="EditAboutMe" class="button-link">Edit About Me</a>
            </div>
        </div>

        <!-- About Section -->
        <div class="about-box">
            <c:choose>
                <c:when test="${not empty user and not empty user.description}">
                    ${user.description}
                </c:when>
                <c:otherwise>
                    <em>No description provided yet.</em>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
