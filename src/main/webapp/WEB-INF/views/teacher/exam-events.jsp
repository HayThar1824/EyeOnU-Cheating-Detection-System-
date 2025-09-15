<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Exam Events</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Inter', sans-serif;
}

/* Base */
body {
    background: #94BBE9;   /* new base color */
    color: #000;           /* black text for contrast */
    padding: 24px;
}

/* Header */
.header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 18px;
}
.header h1 {
    color: #000;
    font-size: 1.6rem;
}
.subtle {
    opacity: .8;
}

/* Button */
.btn {
    display: inline-block;
    padding: 10px 14px;
    border-radius: 10px;
    background: #000;
    color: #fff;
    text-decoration: none;
    font-weight: 700;
}
.btn:hover {
    background: #333; /* simple color change, no animation */
}

/* Card */
.card {
    background: #c2d9f2;  /* lighter tone of base */
    border-radius: 12px;
    padding: 16px;
    border: 2px solid #000;
}

/* Table */
.table-wrap {
    overflow: auto;
    margin-top: 12px;
}
table {
    width: 100%;
    border-collapse: collapse;
}
thead {
    background: #000;
    color: #fff;
}
th, td {
    padding: 10px 12px;
    text-align: left;
    font-size: 14px;
    border-bottom: 1px solid #999;
}
tbody tr:nth-child(even) {
    background: #e6f0fa; /* subtle light blue */
}
tbody tr:hover {
    background: #d1e4f7; /* simple hover color, no animation */
}

/* Badge */
.badge {
    display: inline-block;
    background: #000;
    color: #fff;
    padding: 3px 8px;
    border-radius: 999px;
    font-size: 12px;
}

/* Metadata */
.meta {
    font-size: 12px;
    opacity: .85;
}
</style>
</style>
</head>
<body>

<div class="header">
  <h1>Exam Events</h1>  
  <a href="javascript:history.back()" class="btn">Back</a>
</div>

<div class="card">
  <div class="table-wrap">
    <table>
      <thead>
        <tr>
          <th>#</th>
          <th>Type</th>
          <th>Server Time</th>
          <th>extra_json</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="e" items="${events}" varStatus="st">
          <tr>
            <td>${st.index + 1}</td>
            <td><span class="badge">${e.type}</span></td>
            <td>${empty e.tsServer ? '�' : e.tsServer}</td>
            <td class="meta"><c:out value="${e.extraJson}" /></td>
          </tr>
        </c:forEach>

        <c:if test="${empty events}">
          <tr>
            <td colspan="4" class="subtle">No events found for this Test/Student.</td>
          </tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>
