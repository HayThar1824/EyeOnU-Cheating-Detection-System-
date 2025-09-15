<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add MCQ Question</title>
<style>
    body {
        margin: 0;
        padding: 40px 20px;
        background-color: #94BBE9;
        font-family: 'Inter', sans-serif;
        color: #000;
    }

    h2 {
        text-align: center;
        margin-bottom: 24px;
        font-size: 24px;
        font-weight: 600;
    }

    form {
        max-width: 600px;
        margin: 0 auto;
        background: #fff;
        border-radius: 16px;
        padding: 30px;
        border: 2px solid #000;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
    }

    label {
        display: block;
        margin-top: 15px;
        font-weight: 600;
        font-size: 14px;
    }

    input[type="text"],
    textarea,
    select {
        width: 100%;
        padding: 12px;
        margin-top: 5px;
        border: 1px solid #000;
        border-radius: 8px;
        font-size: 15px;
        background: #fdfdfd;
        color: #000;
    }

    textarea {
        resize: vertical;
    }

    button {
        width: 100%;
        margin-top: 24px;
        padding: 14px;
        background-color: #000;
        color: #fff;
        font-weight: 600;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.2s ease;
    }

    button:hover {
        background-color: #333;
    }

    @media (max-width: 600px) {
        body {
            padding: 20px;
        }

        form {
            padding: 20px;
        }
    }
</style>

<body>
<h2>Question ${count} of 10</h2>

<form action="${pageContext.request.contextPath}/teacher/save-mcq" method="post">
    <input type="hidden" name="testId" value="${testId}">
    <input type="hidden" name="subjectId" value="${subjectId}">
    <input type="hidden" name="count" value="${count}">

    <label>Question:</label><br>
    <textarea name="questionText" required></textarea><br><br>

    <label>Option A:</label><input type="text" name="optionA" required><br>
    <label>Option B:</label><input type="text" name="optionB" required><br>
    <label>Option C:</label><input type="text" name="optionC" required><br>
    <label>Option D:</label><input type="text" name="optionD" required><br>

    <label>Correct Answer:</label>
    <select name="correctAnswer" required>
        <option value="A">A</option>
        <option value="B">B</option>
        <option value="C">C</option>
        <option value="D">D</option>
    </select><br><br>

    <button type="submit">Save & Next</button>
</form>
</body>
</html>
