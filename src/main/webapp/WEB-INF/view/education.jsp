<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Education</title>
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
        .education-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
        }
        .education-card {
            background: rgba(255, 215, 0, 0.05);
            border: 1px solid rgba(255, 215, 0, 0.4);
            border-radius: 15px;
            padding: 20px;
            position: relative;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .education-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 20px rgba(255, 215, 0, 0.5);
        }
        .delete-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            background: #FFD700;
            border: none;
            border-radius: 50%;
            width: 25px;
            height: 25px;
            font-weight: bold;
            color: #000;
            cursor: pointer;
        }
        .degree {
            font-size: 1.2rem;
            font-weight: bold;
            color: #FFD700;
            margin-bottom: 5px;
        }
        .institution {
            font-size: 1rem;
            color: #fff;
            margin-bottom: 5px;
        }
        .duration, .grade {
            font-size: 0.9rem;
            color: #ccc;
            margin-bottom: 5px;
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

<h1>My Education</h1>

<div class="education-container">
    <c:if test="${not empty educations}">
        <c:forEach var="edu" items="${educations}">
            <div class="education-card">
                <form action="deleteEducation" method="post" style="margin:0;">
                    <input type="hidden" name="id" value="${edu.id}" />
                    <button type="submit" class="delete-btn">×</button>
                </form>
                 <div class="degree">${edu.degree} in ${edu.fieldOfStudy}</div>
                 <div class="institution">${edu.institutionName}</div>
					<div class="duration">${edu.startYear} - ${edu.endYear}</div>
                 <c:if test="${not empty edu.percentage}">
                     <div class="grade">Percentage: ${edu.percentage}%</div>
                 </c:if>
             </div>
         </c:forEach>    </c:if>

    <!-- Add Education Card -->
    <a href="addEducation" class="add-card">+</a>
</div>

</body>
</html>
