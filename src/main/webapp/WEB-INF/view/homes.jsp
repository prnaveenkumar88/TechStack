<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import="com.techstack.model.User"%>
<%@ page import="com.techstack.model.LanguageKnown"%>
<%@ page import="java.util.ArrayList"%>
<%
    // This section ensures the 'user' and its related lists are never null
    User user = (User) session.getAttribute("user");
    if(user == null) user = new User(); // prevent NullPointerException
    
    // Check if the lists stored in the session by the controller are available.
    @SuppressWarnings("unchecked")
    java.util.List<com.techstack.model.Education> educations = (java.util.List<com.techstack.model.Education>) session.getAttribute("educations");
    if (educations == null) educations = new ArrayList<>();
    
    @SuppressWarnings("unchecked")
    java.util.List<com.techstack.model.Experience> experiences = (java.util.List<com.techstack.model.Experience>) session.getAttribute("experiences");
    if (experiences == null) experiences = new ArrayList<>();
    
    @SuppressWarnings("unchecked")
    java.util.List<com.techstack.model.Project> projects = (java.util.List<com.techstack.model.Project>) session.getAttribute("projects");
    if (projects == null) projects = new ArrayList<>();

    @SuppressWarnings("unchecked")
    java.util.List<com.techstack.model.LanguageKnown> languagesFromSession =
        (java.util.List<com.techstack.model.LanguageKnown>) session.getAttribute("languages");
    if (languagesFromSession == null) languagesFromSession = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<title>My Profile - TechStack</title>
<style>
body {
margin: 0;
font-family: 'Poppins', sans-serif;
background: #050505;
color: #fdf7e3;
}

/* Navbar */
.navbar {
position: sticky;
top: 0;
z-index: 1000;
display: flex;
justify-content: space-between;
align-items: center;
padding: 18px 60px;
background: rgba(0, 0, 0, 0.9);
backdrop-filter: blur(12px);
border-bottom: 1px solid rgba(255, 215, 0, 0.15);
}

.navbar-left {
font-size: 22px;
font-weight: 700;
letter-spacing: 2px;
color: #FFD700;
}

.navbar-center a, .navbar-profile {
margin: 0 14px;
text-decoration: none;
color: #f7f1d0;
font-size: 0.98rem;
text-transform: uppercase;
letter-spacing: 1.2px;
position: relative;
transition: color 0.3s ease;
}

.navbar-center a::after, .navbar-profile::after {
content: "";
position: absolute;
left: 0;
bottom: -4px;
width: 0;
height: 2px;
background: linear-gradient(90deg, #ffd700, #fff4c2);
transition: width 0.25s ease;
}

.navbar-center a:hover::after, .navbar-profile:hover::after {
width: 100%;
}

.navbar-center a:hover, .navbar-profile:hover {
color: #FFD700;
}

.navbar-right {
display: flex;
align-items: center;
gap: 10px;
color: #f7f1d0;
font-size: 0.9rem;
}

.profile-icon {
width: 30px;
height: 30px;
border-radius: 50%;
object-fit: cover;
border: 2px solid #FFD700;
}

/* Page container */
.page-wrap {
max-width: 1100px;
margin: 40px auto 80px;
padding: 0 20px;
}

/* Profile header */
.profile-hero {
display: grid;
grid-template-columns: 320px 1fr;
gap: 30px;
padding: 36px;
border-radius: 24px;
background: radial-gradient(circle at top left, #1b1b12 0%, #050505 55%, #000 100%);
box-shadow: 0 18px 45px rgba(0, 0, 0, 0.8);
border: 1px solid rgba(255, 215, 0, 0.1);
position: relative;
}

.photo-box {
border-radius: 18px;
overflow: hidden;
background: #121212;
box-shadow: 0 10px 28px rgba(0, 0, 0, 0.9);
display: flex;
flex-direction: column;
align-items: center;
justify-content: center;
}

.photo-box img {
width: 100%;
height: 320px;
object-fit: cover;
display: block;
}

.edit-photo {
margin-top: 14px;
padding: 6px 16px;
}

.edit-photo a {
color: #14120d;
background: linear-gradient(90deg, #ffd700, #fff4c2);
padding: 6px 14px;
border-radius: 8px;
font-weight: 600;
font-size: 0.85rem;
text-decoration: none;
box-shadow: 0 4px 12px #ffd70060;
transition: all 0.3s ease;
letter-spacing: 0.5px;
}

.edit-photo a:hover {
filter: brightness(1.1);
letter-spacing: 1px;
}

.profile-main {
display: flex;
flex-direction: column;
justify-content: center;
}

.user-name {
font-size: 2.4rem;
font-weight: 800;
color: #FFD700;
letter-spacing: 1px;
margin-bottom: 6px;
}

.user-tagline {
font-size: 1rem;
color: #e2ddc0;
opacity: 0.85;
margin-bottom: 18px;
}

.info-row {
display: flex;
flex-wrap: wrap;
gap: 22px;
margin-bottom: 18px;
font-size: 0.96rem;
}

.info-item-label {
text-transform: uppercase;
font-size: 0.78rem;
letter-spacing: 1.6px;
color: #c9b46a;
margin-bottom: 2px;
}

.info-item-value {
color: #fdf7e3;
}

.contact-inline {
display: flex;
flex-wrap: wrap;
gap: 12px 24px;
margin-top: 10px;
font-size: 0.9rem;
}

.contact-inline a {
color: #fdf7e3;
text-decoration: none;
display: inline-flex;
align-items: center;
gap: 6px;
padding: 8px 16px;
border-radius: 8px;
background: rgba(255, 215, 0, 0.08);
border: 1px solid rgba(255, 215, 0, 0.15);
transition: all 0.3s ease;
}

.contact-inline a:hover {
color: #14120d;
background: linear-gradient(90deg, #ffd700, #fff4c2);
border-color: #ffd700;
transform: translateY(-1px);
}

/* Button group */
.button-group {
display: flex;
gap: 16px;
margin-top: 20px;
}

.button-link {
background: linear-gradient(92deg, #ffd700 70%, #fff4c2 100%);
color: #14120d;
padding: 12px 24px;
border-radius: 10px;
font-weight: 700;
font-size: 0.95rem;
text-decoration: none;
box-shadow: 0 6px 20px #ffd70055;
cursor: pointer;
transition: all 0.3s ease;
letter-spacing: 0.5px;
text-transform: uppercase;
}

.button-link:hover {
filter: brightness(1.1);
letter-spacing: 1px;
transform: translateY(-2px);
}

/* Sections */
.section {
margin-top: 60px;
}

.section-title {
font-size: 1.4rem;
text-transform: uppercase;
letter-spacing: 2px;
color: #FFD700;
margin-bottom: 24px;
font-weight: 700;
}

.section-title::before {
content: "";
display: inline-block;
width: 50px;
height: 3px;
margin-right: 12px;
vertical-align: middle;
background: linear-gradient(90deg, #ffd700, #ffefb0);
border-radius: 2px;
}

/* About box */
.about-box {
background: linear-gradient(135deg, #141410, #090909);
border-radius: 18px;
padding: 28px 32px;
border: 1px solid rgba(255, 215, 0, 0.12);
box-shadow: 0 12px 32px rgba(0, 0, 0, 0.85);
font-size: 1rem;
line-height: 1.75;
color: #f6f0cf;
}

.about-placeholder {
opacity: 0.7;
font-style: italic;
color: #d3cba4;
}

/* Grid + cards */
.container-grid {
display: grid;
grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
gap: 24px;
}

.card {
position: relative;
background: radial-gradient(circle at top left, #181818 0%, #080808 60%);
border-radius: 18px;
padding: 24px 26px 28px;
border: 1px solid rgba(255, 215, 0, 0.18);
box-shadow: 0 14px 35px rgba(0, 0, 0, 0.85);
transition: all 0.3s ease;
overflow: hidden;
}

.card::before {
content: '';
position: absolute;
top: 0;
left: 0;
right: 0;
height: 4px;
background: linear-gradient(90deg, #ffd700, #fff4c2);
}

.card:hover {
transform: translateY(-6px);
box-shadow: 0 22px 45px rgba(0, 0, 0, 0.95), 0 0 0 1px rgba(255, 215, 0, 0.3);
}

.pill {
display: inline-block;
font-size: 0.7rem;
letter-spacing: 1.5px;
text-transform: uppercase;
color: #d9ca88;
background: rgba(255, 215, 0, 0.12);
border-radius: 20px;
border: 1px solid rgba(255, 215, 0, 0.3);
padding: 4px 12px;
margin-bottom: 12px;
font-weight: 600;
}

.degree, .company-name, .project-name {
font-size: 1.15rem;
font-weight: 700;
color: #fdf7e3;
margin-bottom: 8px;
letter-spacing: 0.3px;
}

.institution, .role, .project-tech {
font-size: 0.95rem;
color: #d3cba4;
margin-bottom: 6px;
font-weight: 500;
}

.duration, .grade, .project-desc, .description {
font-size: 0.88rem;
color: #b7b291;
line-height: 1.65;
}

/* Delete button */
.delete-btn {
position: absolute;
top: 12px;
right: 12px;
background: rgba(255, 77, 77, 0.9);
color: #fff;
border: none;
border-radius: 50%;
width: 28px;
height: 28px;
font-size: 1.1rem;
font-weight: bold;
cursor: pointer;
transition: all 0.25s ease;
box-shadow: 0 4px 12px rgba(255, 77, 77, 0.4);
}

.delete-btn:hover {
background: #ff4d4d;
transform: scale(1.1);
box-shadow: 0 6px 16px rgba(255, 77, 77, 0.6);
}

/* Add card */
.add-card {
display: flex;
align-items: center;
justify-content: center;
font-size: 3.2rem;
font-weight: 800;
color: #FFD700;
background: rgba(255, 215, 0, 0.06);
border: 2px dashed rgba(255, 215, 0, 0.4);
border-radius: 18px;
cursor: pointer;
transition: all 0.3s ease;
text-decoration: none;
font-family: 'Poppins', sans-serif;
}

.add-card:hover {
background: rgba(255, 215, 0, 0.12);
border-color: #FFD700;
transform: scale(1.05);
color: #fff;
}

/* Contact actions */
.contact-actions {
margin-top: 60px;
display: flex;
gap: 16px;
flex-wrap: wrap;
justify-content: center;
}

/* Responsive */
@media (max-width: 900px) {
.navbar {
padding: 14px 22px;
}
.profile-hero {
grid-template-columns: 1fr;
padding: 26px 22px;
gap: 20px;
}
.container-grid {
grid-template-columns: 1fr;
gap: 20px;
}
.button-group {
flex-direction: column;
}
}
</style>
</head>
<body>

<div class="navbar">
<div class="navbar-left">TechStack</div>
<div class="navbar-center">
<a href="profile">About</a> <a href="experience">Experience</a> <a href="education">Education</a> <a href="project">Projects</a> <a href="profile">Contact</a>
</div>
<div class="navbar-right">
<a href="updateProfile" class="navbar-profile">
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

<div class="page-wrap">
<!-- Profile header -->
<div class="profile-hero">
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
<div class="profile-main">
<div class="user-name">
<c:out value="${user != null ? user.name : 'Guest'}" />
</div>
<div class="info-row">
<div>
<div class="info-item-label">Highest Qualification</div>
<div class="info-item-value">
<c:out value="${user.qualification}" />
</div>
</div>
<div>
<div class="info-item-label">Date of birth</div>
<div class="info-item-value">
<c:out value="${user.dob}" />
</div>
</div>
<div>
<div class="info-item-label">Phone</div>
<div class="info-item-value">
<c:out value="${user.phoneNumber}" />
</div>
</div>
<div>
<div class="info-item-label">Email</div>
<div class="info-item-value">
<c:out value="${user.email}" />
</div>
</div>
<div>
<div class="info-item-label">Location</div>
<div class="info-item-value">
<c:out value="${user.location}" />
</div>
</div>
<div>
<div class="info-item-label">LinkedIn</div>
<div class="info-item-value">
<c:out value="${user.linkedIn}" />
</div>
</div>
</div>

<div class="info-row">
<div style="grid-column: 1 / -1;">
<div class="info-item-label">Languages Known</div>
<div class="info-item-value">
<ul style="margin: 4px 0 0 0; padding-left: 20px; list-style: disc;">
<c:forEach var="lang" items="${languages}">
<li>${lang.language}</li>
</c:forEach>
<c:if test="${empty languages}">
<li style="color:#b7b291;">No languages added yet</li>
</c:if>
</ul>
</div>
</div>
</div>

<div class="button-group">
<a href="updateProfile" class="button-link">Edit Profile Details</a>
<a href="EditAboutMe" class="button-link">Edit About Me</a>
</div>
</div>
</div>

<!-- About -->
<div class="about-box" style="margin-top: 40px;">
<c:choose>
<c:when test="${not empty user.description}">
${user.description}
</c:when>
<c:otherwise>
<div class="about-placeholder">No description provided yet. <a href="EditAboutMe" style="color: #FFD700; text-decoration: underline; font-weight: 600;">Click here to add one.</a></div>
</c:otherwise>
</c:choose>
</div>

<!-- Education -->
<div id="education" class="section">
<div class="section-title">My Education</div>
<div class="container-grid">
<c:forEach var="edu" items="${educations}">
<div class="card">
<form action="deleteEducation" style="margin: 0; position: absolute; top: 0; right: 0; width: 40px; height: 40px;">
<input type="hidden" name="id" value="${edu.id}" />
<button type="submit" class="delete-btn">×</button>
</form>
<span class="pill">Education</span>
<div class="degree">${edu.degree} in ${edu.fieldOfStudy}</div>
<div class="institution">${edu.institutionName}</div>
<div class="duration">${edu.startYear} - ${edu.endYear}</div>
<c:if test="${not empty edu.percentage and edu.percentage != 0}">
<div class="grade">Percentage: ${edu.percentage}%</div>
</c:if>
</div>
</c:forEach>
<a href="addEducation" class="add-card">+</a>
</div>
</div>

<!-- Experience -->
<div id="experience" class="section">
<div class="section-title">My Experiences</div>
<div class="container-grid">
<c:forEach var="exp" items="${experiences}">
<div class="card">
<form action="deleteExperience" method="post" style="margin: 0; position: absolute; top: 0; right: 0; width: 40px; height: 40px;">
<input type="hidden" name="id" value="${exp.id}" />
<button type="submit" class="delete-btn">×</button>
</form>
<span class="pill">Experience</span>
<div class="company-name">${exp.companyName}</div>
<div class="role">${exp.role}</div>
<div class="duration">${exp.startDate} -
<c:choose>
<c:when test="${exp.endDate != null}">${exp.endDate}</c:when>
<c:otherwise>Present</c:otherwise>
</c:choose>
</div>
<div class="description">${exp.description}</div>
</div>
</c:forEach>
<a href="addExperience" class="add-card">+</a>
</div>
</div>

<!-- Projects -->
<div id="projects" class="section">
<div class="section-title">My Projects</div>
<div class="container-grid">
<c:forEach var="proj" items="${projects}">
<div class="card">
<form action="deleteProject" method="post" style="margin: 0; position: absolute; top: 0; right: 0; width: 40px; height: 40px;">
<input type="hidden" name="id" value="${proj.id}" />
<button type="submit" class="delete-btn">×</button>
</form>
<span class="pill">Project</span>
<div class="project-name">${proj.name}</div>
<div class="project-tech">${proj.techStack}</div>
<div class="project-desc">${proj.shortDescription}</div>
</div>
</c:forEach>
<a href="addProject" class="add-card">+</a>
</div>
</div>

<!-- Contact Actions -->
<div class="contact-actions">
<a href="tel:${user.phoneNumber}" class="contact-inline">📞 Call</a>
<a href="mailto:${user.email}" class="contact-inline">✉️ Email</a>
<a href="${user.linkedIn}" target="_blank" class="contact-inline">🔗 LinkedIn</a>
</div>
</div>

</body>
</html>
