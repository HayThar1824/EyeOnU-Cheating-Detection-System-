<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html>
<head>
    <title>Students</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/view.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    
</head>
<body>
<h2>Students</h2>
<c:choose>
    <c:when test="${not empty currentStudent}">
        <div>Logged in as: <b>${currentStudent}</b> |
            <a href="<c:url value='/logout'/>">Logout</a></div>
    </c:when>
    <c:otherwise>
        <div><a href="<c:url value='/login'/>">Login</a></div>
    </c:otherwise>
</c:choose>
<table border="1" cellpadding="4" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Class_ID</th>
        <th>Photo</th>
        <th>Name</th>
        <th>Email</th>
        <th>Password (hash)</th>
    </tr>
    <c:forEach var="s" items="${students}">
        <tr>
            <td>${s.studentId}</td>
            <td>${s.classId}</td>
            <td>
                <c:if test="${not empty s.photoPath}">
					<img src="${pageContext.request.contextPath}${s.photoPath}" width="80" height="80" alt="Student Photo"/>
                </c:if>
            </td>
            <td>${s.name}</td>
            <td>${s.email}</td>
            <td>${s.password}</td>
        </tr>
    </c:forEach>
</table>
<table border="1" cellpadding="4" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Faculty_ID</th>
        <th>Photo</th>
        <th>Name</th>
        <th>Email</th>
        <th>Password (hash)</th>
    </tr>
    <c:forEach var="t" items="${teachers}">
        <tr>
            <td>${t.teacherId}</td>
            <td>${t.facultyId}</td>
            <td>
                <c:if test="${not empty t.photoPath}">
					<img src="${pageContext.request.contextPath}${t.photoPath}" width="80" height="80" alt="Teacher Photo"/>
                </c:if>
            </td>
            <td>${t.name}</td>
            <td>${t.email}</td>
            <td>${t.password}</td>
        </tr>
    </c:forEach>
</table>
<p><a href="<c:url value='/'/>">Home</a></p>
</body>
</html>
