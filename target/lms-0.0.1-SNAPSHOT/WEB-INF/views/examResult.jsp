<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>${test.testTitle} - Result</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">

  <style>
    body {
      background-color: #94BBE9;
      font-family: 'Inter', sans-serif;
      color: #000;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 40px 20px;
    }

    .container {
      background: #fff;
      border-radius: 16px;
      padding: 30px;
      max-width: 600px;
      width: 100%;
      border: 2px solid #000;
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
    }

    h2 {
      text-align: center;
      font-weight: 700;
      margin-bottom: 24px;
    }

    p {
      font-size: 16px;
      margin-bottom: 12px;
    }

    .alert {
      font-size: 15px;
      font-weight: 500;
      text-align: center;
      border-radius: 10px;
      padding: 15px;
    }

    .btn-primary {
      background-color: #000;
      border: none;
      font-weight: 600;
      width: 100%;
      padding: 12px;
      border-radius: 10px;
      font-size: 16px;
    }

    .btn-primary:hover {
      background-color: #333;
    }
  </style>
</head>
<body class="p-4">
<div class="container">
  <h2>${test.testTitle} - Result</h2>
  <p>Student: ${student.name}</p>
  <p>Total Questions: ${totalQuestions}</p>
  <p>Correct Answers: ${scoreCorrect}</p>
  <p>Score (%): ${scorePercent}</p>
  <c:choose>
  <c:when test="${suspectedCheat == true}">
    <div class="alert alert-danger mt-3" role="alert">
      ?? This attempt was <strong>FLAGGED</strong> for unusual activity.
    </div>
  </c:when>
  <c:otherwise>
    <div class="alert alert-success mt-3" role="alert">
      ? This attempt appears <strong>clean</strong> (no suspicious activity detected).
    </div>
  </c:otherwise>
</c:choose>
<a href="${pageContext.request.contextPath}/studentDashboard" class="btn btn-primary mt-3">
    Back to Dashboard
</a>
</div>
</body>
</html>
