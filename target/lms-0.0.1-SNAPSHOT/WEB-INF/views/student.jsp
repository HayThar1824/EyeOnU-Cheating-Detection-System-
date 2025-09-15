<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    /* General body styling */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        background-color: #f0f2f5; /* light page background */
    }

    /* Sidebar styling */
    .sidebar {
        width: 220px;
        height: 100vh;
        position: fixed;
        background-color: #ffffff; /* white sidebar */
        box-shadow: 2px 0 5px rgba(0,0,0,0.1);
        padding-top: 20px;
    }

    /* Sidebar profile section */
    .sidebar .profile {
        text-align: center;
        margin-bottom: 30px;
    }

    .sidebar .profile img {
        width: 80px;
        height: 80px;
        border-radius: 50%;
        margin-bottom: 10px;
    }

    /* Sidebar links (Exam, Result, View Course, Profile) */
    .sidebar a {
        display: block;
        padding: 12px 20px;
        color: #333333;
        text-decoration: none;
        border-radius: 8px;
        margin: 5px 10px;
        background-color: #ffffff; /* default white background */
        font-weight: 500;
        transition: background-color 0.3s, color 0.3s, box-shadow 0.3s, transform 0.3s;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05); /* subtle shadow */
    }

    /* Hover and active state */
    .sidebar a.active,
    .sidebar a:hover {
        background-color: #94BBE9; /* blue highlight */
        color: #ffffff;
        box-shadow: 0 4px 12px rgba(0,0,0,0.2); /* stronger shadow */
        transform: translateY(-2px); /* subtle lift */
    }

    /* Content area */
    .content {
        margin-left: 240px;
        padding: 30px;
    }

    /* Sections */
    .section {
        display: none;
    }

    .section.active {
        display: block;
    }

    /* Tables styling */
    table.table {
        background-color: #ffffff; /* white table background */
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    }

    thead.table-dark {
        background-color: #94BBE9 !important; /* blue header */
        color: #fff;
    }

    /* Buttons inside tables */
    .btn-success {
        background-color: #4CAF50;
        border-color: #4CAF50;
        transition: background-color 0.3s, transform 0.2s;
    }

    .btn-success:hover {
        background-color: #45a049;
        border-color: #45a049;
        transform: translateY(-2px);
    }

    /* Paragraph for no data */
    .section p {
        background-color: #ffffff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    }

    /* Optional: icons turn blue on hover to match sidebar */
    .sidebar a:hover::before {
        color: #ffffff;
    }
</style>

   
</head>
<body>

<div class="sidebar">
    <div class="profile">
        <img src="<c:out value='${student.photoPath}'/>" alt="Profile Photo">
        <h5><c:out value="${student.name}"/></h5>
    </div>
    <a class="active" onclick="showSection('profile')">📌 Profile</a>
    <a onclick="showSection('exam')">📝 Exam</a>
    <a onclick="showSection('result')">📊 Result</a>
    <a onclick="showSection('course')">📚 View Course</a>
</div>

<div class="content">
    <!-- Profile Section -->
    <div id="profile" class="section active">
        <h2>👤 Profile Details</h2>
        <p><strong>Name:</strong> <c:out value="${student.name}"/></p>
        <p><strong>Email:</strong> <c:out value="${student.email}"/></p>
        <p><strong>Class ID:</strong> <c:out value="${student.classId}"/></p>
    </div>

<!-- Exam Section -->
<div id="exam" class="section">
    <h2>📝 Exams</h2>
    <c:choose>
        <c:when test="${not empty exams}">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>#</th>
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
<a href="${pageContext.request.contextPath}/exam/start/${exam.testId}?studentId=${student.studentId}" 
   class="btn btn-success btn-sm">Start</a>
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


    <!-- Result Section -->
<!-- Result Section -->
<div id="result" class="section">
    <h2>📊 Results</h2>

    <c:choose>
        <c:when test="${not empty resultsWithTitle}">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Course / Test</th>
                        <th>Score (%)</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="res" items="${resultsWithTitle}" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${res.testTitle}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${res.score == null}">
                                        <span class="text-secondary">Not Taken</span>
                                    </c:when>
                                    <c:when test="${res.score >= 50}">
                                        <span class="text-success">${res.score}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-danger">${res.score}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <p>No results available yet.</p>
        </c:otherwise>
    </c:choose>
</div>




<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function showSection(sectionId) {
        // Hide all sections
        document.querySelectorAll('.section').forEach(sec => sec.classList.remove('active'));
        // Show clicked section
        document.getElementById(sectionId).classList.add('active');

        // Update sidebar active link
        document.querySelectorAll('.sidebar a').forEach(link => link.classList.remove('active'));
        event.target.classList.add('active');
    }
</script>
</body>
</html>
