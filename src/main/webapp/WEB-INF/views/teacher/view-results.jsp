<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Results</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
/* Reset & Base */
*{margin:0;padding:0;box-sizing:border-box;font-family:'Inter',sans-serif}
html,body{height:100%;background:#94BBE9;color:#000}

/* Layout */
.dashboard{display:flex;min-height:100vh}

/* Sidebar */
.sidebar{
  width:250px;background-color:#d0e2f9;padding:30px 20px;
  display:flex;flex-direction:column;border-right:1px solid #ccc
}
.sidebar h2{font-size:1.5rem;color:#0a1a2b;margin-bottom:30px}
.sidebar ul{list-style:none}
.sidebar ul li{margin-bottom:15px}
.sidebar ul li a{
  text-decoration:none;color:#0a1a2b;font-weight:600;
  padding:10px 15px;display:block;border-radius:10px;transition:background .3s ease
}
.sidebar ul li a:hover,.sidebar ul li a.active{background-color:#c2d9f2}

/* Main */
.main{flex:1;padding:30px;display:flex;flex-direction:column;gap:20px}

/* Header */
header{display:flex;justify-content:space-between;align-items:center;gap:10px}
h1{font-size:clamp(20px,2.0vw,24px);color:#000}

/* Menu button (shown on mobile via media query) */
.menu-btn{
  display:none;padding:6px 10px;border:1px solid #000;border-radius:7px;
  background:#fff;font-weight:700;cursor:pointer;font-size:13px
}

/* Logout */
.logout-btn{
  padding:10px 20px;background:#000;color:#fff;font-weight:600;border:none;border-radius:8px;
  font-size:14px;cursor:pointer;transition:background .3s ease
}
.logout-btn:hover{background:#333}

/* Filters */
.filter-container{
  background:#c2d9f2;padding:20px;border-radius:12px;border:2px solid #000;
  display:flex;flex-wrap:wrap;gap:20px;justify-content:center
}
.filter-container label{font-weight:700;color:#000}
.filter-container select{
  padding:10px;border-radius:8px;border:1px solid #000;background:#fff;color:#000;font-size:15px
}
.filter-container button{
  padding:10px 18px;background:#000;color:#fff;font-weight:700;border:none;border-radius:8px;cursor:pointer;font-size:15px
}
.filter-container button:hover{background:#333}

/* Table */
.table-container{background:#c2d9f2;border:2px solid #000;border-radius:12px;overflow:auto;max-height:60vh}
table{width:100%;border-collapse:collapse;color:#000}
thead{background:#94BBE9;color:#000}
th,td{padding:8px 10px;text-align:left;font-size:14px;border-bottom:1px solid #000;white-space:nowrap}
tbody tr:nth-child(even){background:#e6eef9}
tbody tr:hover{background:#d3e0f7}
thead th{position:sticky;top:0;z-index:1;background:#94BBE9}

/* Mini button */
.btn-mini{
  display:inline-block;background:#94BBE9;color:#000;font-weight:700;
  padding:6px 10px;border-radius:6px;text-decoration:none;border:1px solid #000
}
.btn-mini:hover{background:#7ea8d6}

/* Tablet */
@media (max-width: 992px){
  .main{padding:20px}
  .sidebar{width:230px}
  .filter-container{gap:10px}
}

/* Mobile: off-canvas sidebar + stacked header */
@media (max-width: 720px){
  .dashboard{position:relative}

  .sidebar{
    position:fixed;inset:0 auto 0 0;width:min(78%,260px);
    transform:translateX(-100%);transition:transform .25s ease;z-index:1000;
    box-shadow:0 12px 30px rgba(0,0,0,.25)
  }
  .sidebar.open{transform:translateX(0)}

  header{flex-wrap:wrap;gap:10px}
  .main{padding:16px}
  .menu-btn{display:inline-block}
  .logout-btn{padding:8px 12px;font-size:13px}
}

/* Backdrop */
.backdrop{display:none;position:fixed;inset:0;background:rgba(0,0,0,.35);z-index:900}
.backdrop.show{display:block}
</style>
</head>
<body>

<div class="dashboard">
  <!-- Sidebar -->
  <nav class="sidebar" aria-label="Teacher navigation">
    <h2>Teacher</h2>
    <ul>
      <li><a href="${pageContext.request.contextPath}/teacherDashboard">🏫 Dashboard</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}">✏ Create Question</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/view-results" class="active">📊 View Results</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/manage-exams">🔍 Manage exam</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/paymark-list">📝 Give Results</a></li>
    </ul>
  </nav>

  <!-- Main Content -->
  <main class="main">
    <header>
      <!-- NEW: mobile menu button -->
      <button class="menu-btn" type="button" onclick="toggleSidebar()" aria-label="Open Menu">☰ Menu</button>

      <h1>Student Results</h1>

      <button class="logout-btn"
        onclick="if(confirm('Are you sure you want to logout?')) window.location.href='${pageContext.request.contextPath}/logout'">
        Logout
      </button>
    </header>

    <!-- Filter Form -->
    <form method="get" action="${pageContext.request.contextPath}/teacher/view-results" class="filter-container">
      <div>
        <label for="classId">Class:</label>
        <select name="classId" id="classId">
          <option value="">All</option>
          <c:forEach var="cls" items="${classes}">
            <option value="${cls.classId}" <c:if test="${cls.classId eq selectedClassId}">selected</c:if>>
              ${cls.year} ${cls.sectionOrMajor}
            </option>
          </c:forEach>
        </select>
      </div>

      <div>
        <label for="subjectId">Subject:</label>
        <select name="subjectId" id="subjectId">
          <option value="">All</option>
          <c:forEach var="sub" items="${subjects}">
            <option value="${sub.subjectId}" <c:if test="${sub.subjectId eq selectedSubjectId}">selected</c:if>>
              ${sub.name}
            </option>
          </c:forEach>
        </select>
      </div>

      <button type="submit">Filter</button>
    </form>

    <!-- Results Table -->
    <div class="table-container">
      <table>
        <thead>
          <tr>
            <th>Student Name</th>
            <th>Class</th>
            <th>Subject</th>
            <th>Score</th>
            <th>Cheated</th>
            <th>Cheat Reason</th>
            <th>Events</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="r" items="${results}">
            <tr>
              <td>${r.studentName}</td>
              <td>${r.className}</td>
              <td>${r.subjectName}</td>
              <td>${r.totalScore}</td>
              <td>
                <c:choose>
                  <c:when test="${r.cheated}">Yes</c:when>
                  <c:otherwise>No</c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:choose>
                  <c:when test="${r.cheated}">${empty r.cheatReason ? '—' : r.cheatReason}</c:when>
                  <c:otherwise>—</c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:choose>
                  <c:when test="${r.cheated and r.testId != null and r.studentId != null}">
                    <a class="btn-mini" href="${pageContext.request.contextPath}/teacher/view-events?testId=${r.testId}&studentId=${r.studentId}">
                      View Events
                    </a>
                  </c:when>
                  <c:otherwise>—</c:otherwise>
                </c:choose>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </main>
</div>

<!-- NEW: Backdrop for off-canvas sidebar -->
<div class="backdrop" onclick="toggleSidebar()" aria-hidden="true"></div>

<script>
  function toggleSidebar(){
    const sb = document.querySelector('.sidebar');
    const bd = document.querySelector('.backdrop');
    const isOpen = sb.classList.toggle('open');
    if (bd) bd.classList.toggle('show', isOpen);
  }
</script>

</body>
</html>
