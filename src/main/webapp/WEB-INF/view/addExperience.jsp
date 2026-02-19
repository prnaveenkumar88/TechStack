<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Experience</title>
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
        form {
            max-width: 600px;
            margin: auto;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 215, 0, 0.4);
            border-radius: 15px;
            padding: 30px;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        label {
            font-size: 0.95rem;
            margin-bottom: 5px;
            color: #FFD700;
        }
        input, textarea {
            padding: 10px;
            border-radius: 8px;
            border: 1px solid rgba(255, 215, 0, 0.4);
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            font-size: 1rem;
        }
        input[type="date"] {
            color-scheme: dark;
        }
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        button {
            padding: 12px;
            background: #FFD700;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 1rem;
            color: #000;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        button:hover {
            background: #e6c200;
        }
        .message {
            text-align: center;
            margin-bottom: 15px;
            color: #0f0;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <h1>Add Experience</h1>

    <c:if test="${not empty ExperiencePageMessage}">
        <div class="message">${ExperiencePageMessage}</div>
    </c:if>

    <form action="saveExperience" method="post">
        <label for="companyName">Company Name</label>
        <input type="text" id="companyName" name="companyName" required>

        <label for="role">Role</label>
        <input type="text" id="role" name="role" required>

        <label for="startDate">Start Date</label>
        <input type="date" id="startDate" name="startDate" required>

        <label for="endDate">End Date</label>
        <input type="date" id="endDate" name="endDate">

        <label for="description">Description</label>
        <textarea id="description" name="description" placeholder="Describe your work, responsibilities, achievements..."></textarea>

        <button type="submit">Save Experience</button>
    </form>

</body>
</html>
