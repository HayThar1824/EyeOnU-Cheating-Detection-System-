<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Currently Available Exams</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style type="text/css">
/* Base Reset and Font */
body {
  font-family: 'Inter', sans-serif;
  margin: 0;
  padding: 0;
  background-color:#94BBE9; /* Slight blue background like the dashboard */
  color: #333;
}

/* Header */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 24px 40px;
  background: #d9e8fb;  /* Light blue */
  border-radius: 12px;
  margin: 20px 40px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
}

header h1 {
  margin: 0;
  font-size: 26px;
  font-weight: 700;
}

/* Avatar */
.avatar {
  width: 48px;
  height: 48px;
  background-color: #94BBE9;
  color: white;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-weight: bold;
  font-size: 18px;
  overflow: hidden;
}

.avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  border-radius: 50%;
}

/* Logout Button */
a.btn-logout {
  padding: 8px 16px;
  background-color: #000;
  color: white;
  border-radius: 8px;
  text-decoration: none;
  font-weight: 600;
  transition: background-color 0.2s;
}

a.btn-logout:hover {
  background-color: #333;
}

/* Exam Section */
#exam {
  padding: 30px 40px;
}

/* Exam Table Styles */
table.card {
  width: 100%;
  border-collapse: collapse;
  background-color: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
}

table.card th, table.card td {
backgroung-color:#333;
  padding: 16px 20px;
  text-align: left;
  font-size: 16px;
  color: #333;
  border-bottom: 1px solid #e0e0e0;
}

table.card th {
  background-color: #333;
  color: white;
  font-weight: 600;
}

table.card tr:last-child td {
  border-bottom: none;
}

/* Start Exam Button */
.btn-success {
  padding: 8px 16px;
  background-color: #000;
  color: white;
  border: none;
  text-decoration: none;
  border-radius: 6px;
  font-weight: 600;
  transition: background-color 0.2s;
}

.btn-success:hover {
  background-color: #333;
}

/* No Exams Message */
#exam p {
  font-size: 18px;
  color: #666;
  text-align: center;
  padding: 30px 0;
}

/* Footer */
footer {
  text-align: center;
  padding: 20px 0;
  background-color: #94BBE9;
  color: white;
  font-size: 14px;
  margin-top: 40px;
  border-top-left-radius: 12px;
  border-top-right-radius: 12px;
}
/* Start Exam Button Styling */
.start-button {
  padding: 8px 30px;
  background-color: #00ffe0;
  color: #000;
  border-radius: 8px;
  text-decoration: none;
  font-weight: bold;
  transition: 0.3s;
  display: inline-block;
}
.start-button:hover {
  background-color: #00d4bb;
  transform: scale(1.05);
}

/* Disabled (taken) state */
.disabled-button {
  padding: 8px 25.5px;  /* matches visual width of "Start" */
  background-color: rgb(200,50,50);
  color: #fff;
  border-radius: 8px;
  text-decoration: none;
  font-weight: bold;
  cursor: not-allowed;
  pointer-events: none;
  display: inline-block;
}


</style>
</head>
<body>

<header>
  <h1>Currently Available Exams</h1>
  <div style="display:flex; align-items:center; gap:15px;">
      <div class="avatar">     
<c:choose>
  <c:when test="${not empty student}">
  <c:choose>
    <c:when test="${not empty student.photoPath}">
      <img src="${pageContext.request.contextPath}${student.photoPath}" width="80" height="80" alt="Student Photo"/>
    </c:when>
    <c:otherwise>
      <c:choose>
        <c:when test="${fn:contains(student.name,' ')}">
          ${fn:substring(student.name,0,1)}
          ${fn:substring(student.name, fn:indexOf(student.name,' ')+1, fn:indexOf(student.name,' ')+2)}
        </c:when>
        <c:otherwise>
          ${fn:substring(student.name,0,2)}
        </c:otherwise>
      </c:choose>
    </c:otherwise>
  </c:choose>
  </c:when>
  <c:otherwise>
    SN
  </c:otherwise>
</c:choose>
      </div>
      
      <a href="<c:url value='/logout' />" class="btn-logout">
        Logout
      </a>
  </div>
</header>

<div id="exam" class="section">
    <c:choose>
        <c:when test="${not empty exams}">
            <table class="card">
                <thead>
                    <tr>
                        <th>No.</th>
                        <th>Title</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="exam" items="${exams}" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${exam.testTitle}</td>
                            <td>${exam.date}</td>
                            <td>
							  <c:choose>
							    <c:when test="${fn:contains(takenTestIds, exam.testId)}">
							      <a class="disabled-button">Taken</a>
							    </c:when>
							    <c:otherwise>
							      <a href="${pageContext.request.contextPath}/exam/start/${exam.testId}?studentId=${student.studentId}" 
							         class="start-button">Start</a>
							    </c:otherwise>
							  </c:choose>
							</td>

                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <p>No exams available for your class.</p>
        </c:otherwise>
    </c:choose>
</div>
<a href="<c:url value='/studentDashboard' />" class="btn-back">← Back</a>

<style>
.btn-back {
  display: inline-block;
  padding: 8px 14px;
  background: #000;      /* black background */
  color: #fff;           /* white text */
  text-decoration: none;
  border-radius: 6px;
  font-weight: 600;
  font-size: 14px;
  transition: background .2s ease;
  margin-left:45px;
}
.btn-back:hover {
  background: #333;       /* slightly lighter on hover */
}
</style>
<footer>&copy; 2025 EyeOnU Cheating Detection System. All Rights Reserved.</footer>

</body>
</html>
