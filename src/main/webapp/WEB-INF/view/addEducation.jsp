<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Education</title>
    <style>
        body {
            background-color: #000;
            font-family: 'Poppins', sans-serif;
            color: #FFD700;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .form-container {
            background: rgba(31, 31, 18, 0.9);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(255, 215, 0, 0.5);
            width: 400px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #FFD700;
        }
        label {
            display: block;
            margin-top: 10px;
            color: #fff7da;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #FFD700;
            border-radius: 8px;
            background-color: #111;
            color: #FFD700;
        }
        input:focus {
            outline: none;
            box-shadow: 0 0 8px #FFD700;
        }
        .btn-submit {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 10px;
            background: #FFD700;
            color: #000;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-submit:hover {
            background: #fff7da;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Add Education</h2>
        <form action="saveEducation" method="post">
            
            <label for="institutionName">Institution Name</label>
            <input type="text" id="institutionName" name="institutionName" required>

            <label for="degree">Degree</label>
            <input type="text" id="degree" name="degree" required>

            <label for="fieldOfStudy">Field of Study</label>
            <input type="text" id="fieldOfStudy" name="fieldOfStudy" required>

            <label for="startYear">Start Year</label>
            <input type="number" id="startYear" name="startYear" min="1900" max="2100" required>

            <label for="endYear">End Year</label>
            <input type="number" id="endYear" name="endYear" min="1900" max="2100">

            <label for="percentage">Percentage</label>
            <input type="number" id="percentage" name="percentage" min="0" max="100" required>

            <button type="submit" class="btn-submit">Save Education</button>
        </form>
    </div>
</body>
</html>
