<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Exam Terminated</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">

  <style>
    body {
      background-color: #94BBE9;
      font-family: 'Inter', sans-serif;
      color: #000;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      padding: 20px;
    }

    .card {
      background-color: #fff;
      border: 2px solid #000;
      border-radius: 16px;
      box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
      max-width: 600px;
      width: 100%;
      padding: 30px;
    }

    h1 {
      font-size: 24px;
      font-weight: 700;
      color: #b00020;
      margin-bottom: 20px;
    }

    p {
      font-size: 16px;
      font-weight: 500;
      margin-bottom: 24px;
    }

    .btn-custom {
      background-color: #000;
      color: #fff;
      border: none;
      border-radius: 10px;
      padding: 12px 24px;
      font-weight: 600;
      font-size: 15px;
      text-decoration: none;
      display: inline-block;
    }

    .btn-custom:hover {
      background-color: #333;
      color: #fff;
    }
  </style>
</head>

<body>
  <div class="card text-center">
    <h1>Your exam was terminated</h1>
    <p>The proctoring system flagged a violation for Student <strong>${studentId}</strong>, Test <strong>${testId}</strong>.</p>
    <a href="${pageContext.request.contextPath}/studentDashboard" class="btn btn-custom">Back to Dashboard</a>
  </div>
</body>
</html>
