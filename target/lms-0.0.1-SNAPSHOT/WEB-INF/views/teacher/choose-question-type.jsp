<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Choose Question Type</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        background-color: #94BBE9;
        color: #fff;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100vh;
    }
    h1 { 
        color: #fff; 
        margin-bottom: 30px; 
        font-size: 2.5rem; 
        text-shadow: none; 
    }
    .card-container { 
        display: flex; 
        gap: 40px; 
        flex-wrap: wrap; 
        justify-content: center; 
    }
    .card {
        width: 220px; 
        height: 220px; 
        background-color: rgba(255, 255, 255, 0.2); 
        border-radius: 20px;
        display: flex; 
        flex-direction: column; 
        align-items: center; 
        justify-content: center;
        text-align: center; 
        cursor: pointer; 
        box-shadow: none; 
        border: 1px solid rgba(255, 255, 255, 0.3);
    }
    .card h3 { 
        margin-top: 15px; 
        font-size: 1.3rem; 
        font-weight: 600; 
        color: #fff; 
    }
    .card-icon { 
        font-size: 3rem; 
        color: #fff; 
    }
    .card form { 
        width: 100%; 
        height: 100%; 
        display: flex; 
        align-items: center; 
        justify-content: center; 
        flex-direction: column; 
    }
    .card button { 
        all: unset; 
        cursor: pointer; 
        display: contents; 
    }
</style>
</head>
<body>

<h1>Select Question Type</h1>

<div class="card-container">
    <!-- MCQ -->
    <div class="card">
        <form action="${pageContext.request.contextPath}/teacher/set-test-type" method="post">
            <input type="hidden" name="testId" value="${param.testId}" />
            <input type="hidden" name="testType" value="MCQ" />
            <button type="submit">
                <div class="card-icon">📚</div>
                <h3>MCQ</h3>
            </button>
        </form>
    </div>

    <!-- Essay -->
    <div class="card">
        <form action="${pageContext.request.contextPath}/teacher/set-test-type" method="post">
            <input type="hidden" name="testId" value="${param.testId}" />
            <input type="hidden" name="testType" value="ESSAY" />
            <button type="submit">
                <div class="card-icon">📝</div>
                <h3>Essay</h3>
            </button>
        </form>
    </div>
</div>

</body>
</html>
