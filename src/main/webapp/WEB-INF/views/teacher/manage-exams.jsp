<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Manage Exams</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* ===== Reset & Base ===== */
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter', sans-serif; }
        html, body { height:100%; background:#94BBE9; color:#000; }

        /* ===== Layout ===== */
        .dashboard { display:flex; min-height:100vh; }

        /* ===== Sidebar (same look as Create Test) ===== */
        .sidebar {
            width:250px; background-color:#d0e2f9; padding:30px 20px;
            display:flex; flex-direction:column; border-right:1px solid #ccc;
        }
        .sidebar h2 { font-size:1.5rem; color:#0a1a2b; margin-bottom:30px; }
        .sidebar ul { list-style:none; }
        .sidebar ul li { margin-bottom:15px; }
        .sidebar ul li a {
            text-decoration:none; color:#0a1a2b; font-weight:600;
            padding:10px 15px; display:block; border-radius:10px;
            transition:background .3s ease;
        }
        .sidebar ul li a:hover, .sidebar ul li a.active { background-color:#c2d9f2; }

        /* ===== Main ===== */
        .main { flex:1; padding:30px; display:flex; flex-direction:column; gap:20px; }

        /* ===== Header (title + avatar + logout) ===== */
        header {
            display:flex; justify-content:space-between; align-items:center;
            gap:10px; padding-right:10px;
        }
        .avatar img {
            width:50px; height:50px; border-radius:50%; object-fit:cover;
            border:2px solid #000; background-color:#fff;
        }
        .right-tools { display:flex; align-items:center; gap:10px; }
        .logout-btn {
            padding:8px 16px; background-color:#000; color:#fff; font-weight:600; font-size:14px;
            border:none; border-radius:5px; cursor:pointer;
            transition:background-color .3s ease, box-shadow .3s ease, transform .2s ease;
        }
        .logout-btn:hover { background-color:#222; box-shadow:0 0 6px rgba(0,0,0,.3); transform:translateY(-1px); }
        .logout-btn:active { transform:scale(.97); }

        /* ===== Notes ===== */
        .note { text-align:center; color:#000; font-size:14px; }
        .muted { color:#444; font-style:italic; }

        /* ===== Filter form ===== */
        .filter-card {
            background:#ffffff; border:2px solid #000; border-radius:12px;
            padding:16px; width:100%; max-width:900px; margin:0 auto;
        }
        .filter-form { display:flex; justify-content:center; align-items:center; gap:10px; flex-wrap:wrap; }
        .filter-form select {
            padding:10px 12px; border:1px solid #000; border-radius:8px; background:#fff; color:#000;
        }
        .filter-form button {
            padding:10px 14px; border-radius:8px; background:#000; color:#fff; border:none; cursor:pointer; font-weight:600;
        }
        .filter-form button:hover { background:#333; }

        /* ===== Table ===== */
        .table-card {
            background:#ffffff; border:2px solid #000; border-radius:12px;
            padding:0; width:100%; max-width:1100px; margin:0 auto 24px;
            overflow:hidden;
        }
        table { width:100%; border-collapse:collapse; background:#fff; }
        th, td { border:1px solid #000; padding:10px; text-align:center; font-size:14px; }
        th { background-color:#000; color:#fff; }
        tbody tr:nth-child(even) { background:#e6f0fa; }
        tbody tr:hover { background:#d1e4f7; }

        /* ===== Buttons ===== */
        .delete-btn {
            background-color:#c82121; color:#fff; padding:6px 12px; border:none; cursor:pointer;
            border-radius:8px; font-weight:600;
        }
        .delete-btn:hover { background-color:#a81818; }
        
        /* === Responsive additions (compact) === */

/* Fluid typography (smaller caps) */
h1 { font-size: clamp(20px, 2.0vw, 24px); }
.note, .muted { font-size: clamp(12px, 1.3vw, 14px); }
.filter-form select,
.filter-form button,
th, td { font-size: clamp(12px, 1.4vw, 14px); }

/* Make cards/tables comfortable on wide & small screens */
.filter-card { max-width: 900px; width: 100%; }
.table-card  { max-width: 1100px; width: 100%; overflow: auto; max-height: 60vh; }

/* Sticky table header for long lists */
thead th { position: sticky; top: 0; z-index: 1; }

/* Slightly tighter cells */
th, td { padding: 8px 10px; }

/* Tablet tweaks */
@media (max-width: 992px){
  .main { padding: 20px; }
  .sidebar { width: 230px; }
  .filter-form { gap: 8px; }
}

/* Mobile: off-canvas sidebar + stacked header */
@media (max-width: 720px){
  .dashboard { position: relative; }

  /* Off-canvas sidebar */
  .sidebar{
    position: fixed; inset: 0 auto 0 0;
    width: min(78%, 260px);
    transform: translateX(-100%);
    transition: transform .25s ease;
    z-index: 1000;
    box-shadow: 0 12px 30px rgba(0,0,0,.25);
  }
  .sidebar.open { transform: translateX(0); }

  /* Header & page padding */
  header { flex-wrap: wrap; gap: 10px; padding-right: 0; }
  .main { padding: 16px; }

  /* Mobile menu button (you'll add it in HTML below) */
  .menu-btn{
    display: inline-block !important;
    padding: 6px 10px;
    border: 1px solid #000;
    border-radius: 7px;
    background: #fff;
    font-weight: 700;
    cursor: pointer;
    font-size: 13px;
  }

  /* Backdrop for sidebar */
  .backdrop{
    display: none; position: fixed; inset: 0;
    background: rgba(0,0,0,.35); z-index: 900;
  }
  .backdrop.show{ display: block; }

  /* Controls a bit tighter */
  .filter-form select { padding: 8px 10px; }
  .filter-form button { padding: 8px 12px; }
}

/* Extra-small phones */
@media (max-width: 480px){
  .logout-btn { padding: 8px 12px; font-size: 13px; }
}
        
    </style>
</head>
<body>

<div class="dashboard">
    <!-- ===== Sidebar ===== -->
    <nav class="sidebar">
        <h2>Teacher</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/teacherDashboard">🏫 Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}">✏ Create Question</a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/view-results">📊 View Results</a></li>
            <li><a class="active" href="${pageContext.request.contextPath}/teacher/manage-exams">🔍 Manage exam</a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/paymark-list">📝 Give Results</a></li>
        </ul>
    </nav>

    <!-- ===== Main Content ===== -->
    <main class="main">
        <!-- Header with title + avatar + logout -->
        <header>
        <button class="menu-btn" type="button" onclick="toggleSidebar()" aria-label="Open Menu" style="display:none;">
  ☰ Menu
</button>
        
            <h1>Manage Exams</h1>
            <div class="right-tools">
                
                <button class="logout-btn"
                        onclick="if(confirm('Are you sure you want to logout?')) window.location.href='${pageContext.request.contextPath}/logout'">
                    Logout
                </button>
            </div>
        </header>

        <!-- Assigned classes note -->
        <c:if test="${not empty assignedClassIds}">
            <div class="note">
                You’re assigned to class IDs:
                <strong>
                    <c:forEach var="id" items="${assignedClassIds}" varStatus="st">
                        ${id}<c:if test="${!st.last}">, </c:if>
                    </c:forEach>
                </strong>
            </div>
        </c:if>

        <!-- Filter -->
        <section class="filter-card">
            <form class="filter-form" method="get" action="${pageContext.request.contextPath}/teacher/manage-exams">
                <select name="classId">
                    <option value="">All Classes</option>
                    <c:forEach var="c" items="${classes}">
                        <c:if test="${assignedClassIds.contains(c.classId)}">
                            <option value="${c.classId}" <c:if test="${c.classId == selectedClassId}">selected</c:if>>
                                ${c.year} - ${c.sectionOrMajor}
                            </option>
                        </c:if>
                    </c:forEach>
                </select>
                <button type="submit">Filter</button>
            </form>
        </section>

        <!-- Exams Table -->
        <section class="table-card">
            <table>
                <thead>
                <tr>
                    <th>Test ID</th>
                    <th>Test Name</th>
                    <th>Class</th>
                    <th>Subject</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="test" items="${tests}">
                    <c:choose>
                        <c:when test="${not empty assignedClassIds}">
                            <c:set var="allowedRow" value="false"/>
                            <c:forEach var="aid" items="${assignedClassIds}">
                                <c:if test="${aid == test.classId}">
                                    <c:set var="allowedRow" value="true"/>
                                </c:if>
                            </c:forEach>

                            <c:if test="${allowedRow}">
                                <tr>
                                    <td>${test.testId}</td>
                                    <td>${test.testTitle}</td>
                                    <td>${test.className}</td>
                                    <td>${test.subjectName}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/teacher/drop-exam?testId=${test.testId}"
                                           onclick="return confirm('Are you sure you want to delete this test?');">
                                            <button class="delete-btn" type="button">Delete</button>
                                        </a>
                                    </td>
                                </tr>
                            </c:if>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td>${test.testId}</td>
                                <td>${test.testTitle}</td>
                                <td>${test.className}</td>
                                <td>${test.subjectName}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/teacher/drop-exam?testId=${test.testId}"
                                       onclick="return confirm('Are you sure you want to delete this test?');">
                                        <button class="delete-btn" type="button">Delete</button>
                                    </a>
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>

                <c:if test="${tests == null || tests.isEmpty()}">
                    <tr>
                        <td colspan="5" class="muted">No tests found.</td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </section>
    </main>
</div>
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
