<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import="com.techstack.model.User"%>
<%@ page import="java.util.ArrayList"%>
<%
User user = (User) session.getAttribute("user");
if (user == null)
	user = new User();

@SuppressWarnings("unchecked")
java.util.List<com.techstack.model.Education> educations = (java.util.List<com.techstack.model.Education>) session
		.getAttribute("educations");
if (educations == null)
	educations = new ArrayList<>();

@SuppressWarnings("unchecked")
java.util.List<com.techstack.model.Experience> experiences = (java.util.List<com.techstack.model.Experience>) session
		.getAttribute("experiences");
if (experiences == null)
	experiences = new ArrayList<>();

@SuppressWarnings("unchecked")
java.util.List<com.techstack.model.Project> projects = (java.util.List<com.techstack.model.Project>) session
		.getAttribute("projects");
if (projects == null)
	projects = new ArrayList<>();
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

.navbar-center a {
	margin: 0 14px;
	text-decoration: none;
	color: #f7f1d0;
	font-size: 0.98rem;
	text-transform: uppercase;
	letter-spacing: 1.2px;
	position: relative;
}

.navbar-center a::after {
	content: "";
	position: absolute;
	left: 0;
	bottom: -4px;
	width: 0;
	height: 2px;
	background: linear-gradient(90deg, #ffd700, #fff4c2);
	transition: width 0.25s ease;
}

.navbar-center a:hover::after {
	width: 100%;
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
}

.photo-box {
	border-radius: 18px;
	overflow: hidden;
	background: #121212;
	box-shadow: 0 10px 28px rgba(0, 0, 0, 0.9);
}

.photo-box img {
	width: 100%;
	height: 320px;
	object-fit: cover;
	display: block;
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
	padding-bottom: 2px;
	border-bottom: 1px solid transparent;
	transition: border-color 0.2s ease, color 0.2s ease;
}

.contact-inline a:hover {
	color: #FFD700;
	border-color: rgba(255, 215, 0, 0.5);
}

/* Sections */
.section {
	margin-top: 40px;
}

.section-title {
	font-size: 1.2rem;
	text-transform: uppercase;
	letter-spacing: 2px;
	color: #e7dd9d;
	margin-bottom: 16px;
}

.section-title::before {
	content: "";
	display: inline-block;
	width: 40px;
	height: 2px;
	margin-right: 10px;
	vertical-align: middle;
	background: linear-gradient(90deg, #ffd700, #ffefb0);
}

.about-box {
	background: linear-gradient(135deg, #141410, #090909);
	border-radius: 18px;
	padding: 24px 26px;
	border: 1px solid rgba(255, 215, 0, 0.12);
	box-shadow: 0 10px 28px rgba(0, 0, 0, 0.8);
	font-size: 0.98rem;
	line-height: 1.8;
	color: #f6f0cf;
}

.about-placeholder {
	opacity: 0.7;
	font-style: italic;
}

/* Grid + cards */
.container-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
	gap: 22px;
}

.card {
	position: relative;
	background: radial-gradient(circle at top left, #181818 0%, #080808 60%);
	border-radius: 16px;
	padding: 18px 20px 20px;
	border: 1px solid rgba(255, 215, 0, 0.18);
	box-shadow: 0 12px 30px rgba(0, 0, 0, 0.8);
	transition: transform 0.25s ease, box-shadow 0.25s ease, border-color
		0.25s ease;
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 18px 40px rgba(0, 0, 0, 0.9);
	border-color: rgba(255, 215, 0, 0.4);
}

.pill {
	display: inline-block;
	font-size: 0.75rem;
	letter-spacing: 1.4px;
	text-transform: uppercase;
	color: #d9ca88;
	border-radius: 999px;
	border: 1px solid rgba(255, 215, 0, 0.4);
	padding: 3px 10px;
	margin-bottom: 10px;
}

.degree, .company-name, .project-name {
	font-size: 1.05rem;
	font-weight: 600;
	color: #fdf7e3;
	margin-bottom: 6px;
}

.institution, .role, .project-tech {
	font-size: 0.9rem;
	color: #d3cba4;
	margin-bottom: 4px;
}

.duration, .grade, .project-desc, .description {
	font-size: 0.86rem;
	color: #b7b291;
	line-height: 1.7;
}

/* Simple footer */
.footer {
	margin-top: 60px;
	padding-top: 24px;
	border-top: 1px solid rgba(255, 215, 0, 0.12);
	font-size: 0.78rem;
	color: #8f8a68;
	text-align: center;
}

@media ( max-width : 900px) {
	.navbar {
		padding: 14px 22px;
	}
	.profile-hero {
		grid-template-columns: 1fr;
		padding: 26px 22px;
	}
}
</style>
</head>
<body>

	<div class="navbar">
		<div class="navbar-left">TECHSTACK</div>
		<div class="navbar-center">
			<a href="#about">About</a> <a href="#education">Education</a> <a
				href="#experience">Experience</a> <a href="#projects">Projects</a>
		</div>
		<div class="navbar-right">
			<c:choose>
				<c:when test="${not empty user and user.id ne null}">
					<img src="profilePhoto" alt="Profile" class="profile-icon" />
				</c:when>
				<c:otherwise>
					<img src="/images/default-profile.png" alt="Profile"
						class="profile-icon" />
				</c:otherwise>
			</c:choose>
			<span>Profile</span>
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
			</div>

			<div class="profile-main">
				<div class="user-name">
					<c:out value="${user != null ? user.name : 'Guest'}" />
				</div>
				<div class="user-tagline">
					<c:out value="${user.qualification}" />
				</div>

				<div class="info-row">
					<div>
						<div class="info-item-label">Date of birth</div>
						<div class="info-item-value">
							<c:out value="${user.dob}" />
						</div>
					</div>
					<div>
						<div class="info-item-label">Location</div>
						<div class="info-item-value">
							<c:out value="${user.location}" />
						</div>
					</div>
					<div>
						<div>
							<div class="info-item-label">Languages</div>
							<div class="info-item-value">
								<ul style="margin: 0; padding-left: 18px; list-style: disc;">
									<c:forEach var="lang" items="${sessionScope.languages}">
										<li><c:out value="${lang.language}" /></li>
									</c:forEach>

								</ul>
							</div>
						</div>

					</div>
				</div>
			</div>

			<div class="contact-inline">
				<c:if test="${not empty user.phoneNumber}">
					<a href="tel:${user.phoneNumber}">📞 <span><c:out
								value="${user.phoneNumber}" /></span></a>
				</c:if>
				<c:if test="${not empty user.email}">
					<a href="mailto:${user.email}">✉️ <span><c:out
								value="${user.email}" /></span></a>
				</c:if>
				<c:if test="${not empty user.linkedIn}">
					<a href="${user.linkedIn}" target="_blank">🔗 <span>LinkedIn</span></a>
				</c:if>
			</div>
		</div>
	</div>

	<!-- About -->
	<div id="about" class="section">
		<div class="section-title">About</div>
		<div class="about-box">
			<c:choose>
				<c:when test="${not empty user.description}">
                    ${user.description}
                </c:when>
				<c:otherwise>
					<div class="about-placeholder">A brief professional summary
						will appear here once added to your profile.</div>
				</c:otherwise>
			</c:choose>
		</div>
	</div>

	<!-- Education -->
	<div id="education" class="section">
		<div class="section-title">Education</div>
		<div class="container-grid">
			<c:forEach var="edu" items="${educations}">
				<div class="card">
					<span class="pill">Education</span>
					<div class="degree">${edu.degree}in${edu.fieldOfStudy}</div>
					<div class="institution">${edu.institutionName}</div>
					<div class="duration">${edu.startYear}-${edu.endYear}</div>
					<c:if test="${not empty edu.percentage and edu.percentage != 0}">
						<div class="grade">Percentage: ${edu.percentage}%</div>
					</c:if>
				</div>
			</c:forEach>
		</div>
	</div>

	<!-- Experience -->
	<div id="experience" class="section">
		<div class="section-title">Experience</div>
		<div class="container-grid">
			<c:forEach var="exp" items="${experiences}">
				<div class="card">
					<span class="pill">Experience</span>
					<div class="company-name">${exp.companyName}</div>
					<div class="role">${exp.role}</div>
					<div class="duration">
						${exp.startDate} -
						<c:choose>
							<c:when test="${exp.endDate != null}">${exp.endDate}</c:when>
							<c:otherwise>Present</c:otherwise>
						</c:choose>
					</div>
					<div class="description">${exp.description}</div>
				</div>
			</c:forEach>
		</div>
	</div>

	<!-- Projects -->
	<div id="projects" class="section">
		<div class="section-title">Projects</div>
		<div class="container-grid">
			<c:forEach var="proj" items="${projects}">
				<div class="card">
					<span class="pill">Project</span>
					<div class="project-name">${proj.name}</div>
					<div class="project-tech">${proj.techStack}</div>
					<div class="project-desc">${proj.shortDescription}</div>
				</div>
			</c:forEach>
		</div>
	</div>

	<div class="footer">
		<c:out value="${pageContext.request.serverName}" />
		· Crafted in black and gold elegance
	</div>

	</div>

</body>
</html>
