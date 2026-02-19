<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Project | TechStack</title>
    <style>
        body {
            font-family: 'Poppins', 'Segoe UI', sans-serif;
            background: #000;
            color: #FFD700;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 700px;
            margin: 60px auto;
            background: rgba(20, 20, 20, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0px 0px 30px rgba(255, 215, 0, 0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 30px;
            letter-spacing: 1px;
            background: linear-gradient(135deg, #FFD700, #FFB700);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        label {
            display: block;
            margin: 12px 0 6px;
            font-weight: 600;
        }

        input[type="text"],
        input[type="url"],
        textarea {
            width: 100%;
            padding: 12px 15px;
            border-radius: 12px;
            border: none;
            outline: none;
            background: #111;
            color: #FFD700;
            margin-bottom: 18px;
            font-size: 15px;
            box-shadow: inset 0px 0px 10px rgba(255, 215, 0, 0.25);
            transition: 0.3s;
        }

        input:focus,
        textarea:focus {
            box-shadow: 0px 0px 12px rgba(255, 215, 0, 0.5);
            background: #1a1a1a;
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        .btn {
            display: block;
            width: 100%;
            background: linear-gradient(135deg, #FFD700, #b8860b);
            color: #000;
            font-weight: bold;
            padding: 14px 20px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: 0.3s;
            font-size: 16px;
        }

        .btn:hover {
            background: linear-gradient(135deg, #b8860b, #FFD700);
            transform: translateY(-2px);
            box-shadow: 0px 0px 15px rgba(255, 215, 0, 0.3);
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add New Project</h2>
        <form action="saveProject" method="post">

            <label for="name">Project Name</label>
            <input type="text" id="name" name="name" required>

            <label for="shortDescription">Short Description</label>
            <input type="text" id="shortDescription" name="shortDescription" required>

            <label for="longDescription">Long Description</label>
            <textarea id="longDescription" name="longDescription"></textarea>

            <label for="skillsUsed">Skills Used</label>
            <input type="text" id="techStack" name="skillsUsed" placeholder="e.g., Java, Spring, MySQL">

            <label for="githubLink">GitHub Link</label>
            <input type="url" id="githubLink" name="githubLink">

            <label for="liveDemoLink">Live Demo Link</label>
            <input type="url" id="liveDemoLink" name="liveDemoLink">

            <button type="submit" class="btn">Save Project</button>
        </form>
    </div>
</body>
</html>
