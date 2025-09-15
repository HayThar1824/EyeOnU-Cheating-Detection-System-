<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Essay Question</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 40px 20px;
            background-color: #94BBE9;
            font-family: 'Inter', sans-serif;
            color: #000;
        }

        .form-container {
            max-width: 600px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 16px;
            padding: 30px;
            border: 2px solid #000;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 24px;
            font-size: 24px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 14px;
        }

        textarea,
        input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #000;
            border-radius: 8px;
            font-size: 14px;
            resize: vertical;
            background: #f9f9f9;
        }

        button {
            width: 100%;
            padding: 14px;
            background-color: #000;
            color: #fff;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            cursor: pointer;
        }

        button:hover {
            background-color: #333;
        }

        @media (max-width: 600px) {
            body {
                padding: 20px;
            }

            .form-container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add Essay Question</h2>
    <form action="${pageContext.request.contextPath}/teacher/save-essay" method="post">
        <input type="hidden" name="testId" value="${testId}">
        <input type="hidden" name="subjectId" value="${subjectId}">

        <label for="questionText">Question:</label>
        <textarea id="questionText" name="questionText" rows="5" required></textarea>

        <label for="maxMarks">Max Marks:</label>
        <input id="maxMarks" type="number" name="maxMarks" min="1" required>

        <button type="submit">Save Essay Question</button>
    </form>
</div>

</body>
</html>
