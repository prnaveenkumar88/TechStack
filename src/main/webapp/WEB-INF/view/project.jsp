<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import="com.techstack.model.User"%>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
<title>My Projects</title>
<style>
body {
	font-family: 'Poppins', sans-serif;
	background: #000;
	color: #fff;
	margin: 0;
	padding: 40px;
}

h1 {
	color: #FFD700;
	margin-bottom: 20px;
}

.projects-container {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
	gap: 20px;
}

.project-card {
	position: relative;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 215, 0, 0.4);
	border-radius: 15px;
	padding: 20px;
	transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.project-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 0 20px rgba(255, 215, 0, 0.5);
}

.project-name {
	font-size: 1.3rem;
	font-weight: bold;
	color: #FFD700;
	margin-bottom: 10px;
}

.project-tech {
	font-size: 0.95rem;
	margin-bottom: 8px;
	color: #ccc;
}

.project-desc {
	font-size: 0.9rem;
	color: #aaa;
}

.delete-btn {
	position: absolute;
	top: 10px;
	right: 10px;
	background: #ff4d4d;
	color: #fff;
	border: none;
	border-radius: 8px;
	padding: 4px 10px;
	font-size: 0.8rem;
	cursor: pointer;
	transition: background 0.2s ease;
}

.delete-btn:hover {
	background: #e60000;
}
.delete-symbol {
    font-size: 1.2rem;
    font-weight: bold;
    color: #FFD700;           /* Gold */
    background: rgba(0,0,0,0.6); /* Semi-transparent black */
    border-radius: 50%;
    width: 24px;
    height: 24px;
    text-align: center;
    line-height: 24px;
    cursor: pointer;
    border: none;
    transition: background 0.2s ease, transform 0.2s ease, color 0.2s ease;
}
.delete-symbol:hover {
    background: rgba(255,215,0,0.9); /* gold hover effect */
    color: #000;                     /* black text on hover */
    transform: scale(1.2);
}

.add-card {
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 3rem;
	font-weight: bold;
	color: #FFD700;
	background: rgba(255, 215, 0, 0.05);
	border: 2px dashed #FFD700;
	border-radius: 15px;
	cursor: pointer;
	transition: background 0.2s ease, transform 0.2s ease;
	text-decoration: none;
}

.add-card:hover {
	background: rgba(255, 215, 0, 0.15);
	transform: scale(1.05);
}
</style>
</head>
<body>

	<h1>My Projects</h1>

	<div class="projects-container">
		<c:forEach var="project" items="${user.projects}">
			<div class="project-card">
				<!-- Delete Symbol -->
				<form action="deleteProject" method="post"
					style="position: absolute; top: 0; right: 0; margin: 0;">
					<input type="hidden" name="id" value="${project.id}" />
					<button type="submit" class="delete-symbol">×</button>
				</form>

				<div class="project-name">
					<c:out value="${project.name}" />
				</div>
				<div class="project-tech">
					<c:out value="${project.techStack}" />
				</div>
				<div class="project-desc">
					<c:out value="${project.shortDescription}" />
				</div>
			</div>

		</c:forEach>

		<!-- Add Project Card -->
		<a href="addProject" class="add-card">+</a>
	</div>

</body>
</html>
