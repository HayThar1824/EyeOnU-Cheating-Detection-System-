<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Essay Submission Result</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
  <style>
  body {
    background-color: #94BBE9;
    font-family: 'Inter', sans-serif;
    color: #000;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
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
    font-weight: 700;
    margin-bottom: 20px;
    text-align: center;
  }

  p {
    font-size: 16px;
    font-weight: 500;
    margin-bottom: 20px;
    text-align: center;
  }

  .alert {
    font-size: 16px;
    font-weight: 500;
    text-align: center;
    border-radius: 10px;
    padding: 15px;
  }
</style>
  
</head>
<body class="p-4">
  <div class="container">
    <h2>${test.testTitle} - Submission</h2>
    <p>Student: <strong>${student.name}</strong> (Class ${student.classId})</p>

    <c:choose>
      <c:when test="${suspectedCheat}">
        <div class="alert alert-danger">
          ?? Cheating suspected during exam!
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-success">
          ? Your answers were submitted successfully. Await teacher grading.
        </div>
      </c:otherwise>
    </c:choose>
    <a href="${pageContext.request.contextPath}/studentDashboard" class="btn btn-primary mt-3">
    Back to Dashboard
</a>
  </div>
  
</body>
</html>
