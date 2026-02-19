<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Experiences</title>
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
        .experiences-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
        }
        .experience-card {
            position: relative;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 215, 0, 0.4);
            border-radius: 15px;
            padding: 20px;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .experience-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 20px rgba(255, 215, 0, 0.5);
        }
        .company-name {
            font-size: 1.2rem;
            font-weight: bold;
            color: #FFD700;
            margin-bottom: 8px;
        }
        .role {
            font-size: 1rem;
            font-weight: 500;
            color: #fff;
            margin-bottom: 8px;
        }
        .duration {
            font-size: 0.9rem;
            color: #ccc;
            margin-bottom: 10px;
        }
        .description {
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

    <h1>My Experiences</h1>

    <div class="experiences-container">
        <c:forEach var="exp" items="${experiences}">
            <div class="experience-card">
                <!-- Delete Button -->
                <form action="deleteExperience" method="post" style="margin:0;">
                    <input type="hidden" name="id" value="${exp.id}" />
                    <button type="submit" class="delete-btn">Delete</button>
                </form>

                <div class="company-name"><c:out value="${exp.companyName}" /></div>
                <div class="role"><c:out value="${exp.role}" /></div>
                <div class="duration">
                    <c:out value="${exp.startDate}" /> - 
                    <c:choose>
                        <c:when test="${exp.endDate != null}">
                            <c:out value="${exp.endDate}" />
                        </c:when>
                        <c:otherwise>Present</c:otherwise>
                    </c:choose>
                </div>
                <div class="description"><c:out value="${exp.description}" /></div>
            </div>
        </c:forEach>

        <!-- Add Experience Card -->
        <a href="addExperience" class="add-card">+</a>
    </div>

</body>
</html>
