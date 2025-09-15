<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Past Test Results</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
body {
  font-family: 'Inter', sans-serif;
  margin: 0;
  padding: 0;
  background-color: #e4f0ff;
  color: #0a1a2b;
}

/* === Dashboard-Like Header Container === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #d4e7fa;
  margin: 40px;
  padding: 20px 30px;
  border-radius: 16px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.05);
}

header h1 {
  font-size: 24px;
  font-weight: 700;
  margin: 0;
  color: #1a1a1a;
}

/* === User Box === */
.user-box {
  display: flex;
  align-items: center;
  gap: 14px;
}

.avatar {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  background-color: #94BBE9;
  display: flex;
  justify-content: center;
  align-items: center;
  color: white;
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

a.btn-logout {
  background-color: #000;
  color: white;
  padding: 8px 18px;
  border-radius: 10px;
  text-decoration: none;
  font-weight: bold;
  transition: background 0.3s ease;
}

a.btn-logout:hover {
  background-color: #333;
}

/* === Content Section === */
section.activity {
  padding: 20px 40px;
}

/* Section Title per Subject */
section.activity h2 {
  font-size: 18px;
  background-color: #fff;
  color: #0a1a2b;
  padding: 12px 20px;
  border-radius: 12px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.05);
  font-weight: 600;
  margin-bottom: 15px;
}

/* Result List */
.activity ul {
  list-style: none;
  padding: 0;
  margin-bottom: 30px;
}

.activity ul li {
  padding: 15px 20px;
  margin-bottom: 12px;
  background-color: #ffffff;
  border-radius: 12px;
  box-shadow: 0 5px 10px rgba(0,0,0,0.05);
  font-weight: 500;
  border-left: 5px solid #94BBE9;
}

.activity ul li.warning {
  border-left-color: #ff6b6b;
  color: #ff6b6b;
  font-weight: 600;
}

/* === When No Exams Available === */
.empty-message {
  text-align: center;
  margin-top: 80px;
  font-size: 18px;
  color: #5f6b7a;
}

/* === Footer === */
footer {
  text-align: center;
  padding: 15px 0;
  background-color: #94BBE9;
  color: white;
  font-size: 14px;
  margin-top: 60px;
}

</style>
</head>
<body>

<header style="display:flex; justify-content:space-between; align-items:center; padding:20px 40px;">
  <h1>All Past Test Results</h1>
  <div class="user-box">
    <div class="avatar">
      <c:choose>
        <c:when test="${not empty currentStudent}">
          <c:choose>
            <c:when test="${not empty currentStudent.photoPath}">
              <img src="${pageContext.request.contextPath}${currentStudent.photoPath}" alt="Student Photo"/>
            </c:when>
            <c:otherwise>
              <c:choose>
                <c:when test="${fn:contains(currentStudent.name,' ')}">
                  ${fn:substring(currentStudent.name,0,1)}
                  ${fn:substring(currentStudent.name, fn:indexOf(currentStudent.name,' ')+1, fn:indexOf(currentStudent.name,' ')+2)}
                </c:when>
                <c:otherwise>
                  ${fn:substring(currentStudent.name,0,2)}
                </c:otherwise>
              </c:choose>
            </c:otherwise>
          </c:choose>
        </c:when>
        <c:otherwise>SN</c:otherwise>
      </c:choose>
    </div>
    <a href="<c:url value='/logout' />" class="btn-logout">Logout</a>
  </div>
</header>


<section class="activity">
<c:set var="currentSubjectId" value="0" />

<c:forEach var="e" items="${exams}">
    <c:if test="${e.subjectId != currentSubjectId}">
        <h2>📜 CST-${e.subjectId} : ${subjectMap[e.subjectId].name}</h2>
        <c:set var="currentSubjectId" value="${e.subjectId}" />
    </c:if>

    <ul>
        <c:forEach var="r" items="${results}">
            <c:if test="${r.testId == e.testId}">
                <li class="<c:out value='${r.totalScore lt 20 ? "warning" : ""}'/>">
                    <strong> ${e.date}:</strong> 
                    ${e.testTitle} → Score: ${r.totalScore}
                </li>
            </c:if>
        </c:forEach>
    </ul>
</c:forEach>
</section>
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
