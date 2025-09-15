<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Dashboard - EyeOnU</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">

<style>
  :root{
    --glass: rgba(255,255,255,0.55);
    --border: rgba(0,0,0,0.10);
    --text: #111;
    --card-bg: #ffffff;
    --bg: #94BBE9;
    --btn: #111;
    --btn-contrast: #fff;
    --radius-lg: 0px;
    --radius-md: 12px;
  }

  /* Base */
  * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter',system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial,sans-serif; }
  html, body { height:100%; }
  body { background: var(--bg); color: var(--text); min-height:100vh; overflow-y:auto; }
  a { color: inherit; }

  /* Sticky glass navbar */
  .navbar{
    position: sticky; top:0; z-index:1000;
    display:flex; align-items:center; justify-content:space-between;
    padding:12px 25px;
    background: var(--glass);
    backdrop-filter: blur(10px);
    -webkit-backdrop-filter: blur(10px);
    border-bottom: 1px solid var(--border);
    box-shadow: 0 10px 24px rgba(0,0,0,.08);
    border-radius: 0 0 var(--radius-lg) var(--radius-lg);
  }
  .nav-title{ font-size:1.2rem; font-weight:800; color:var(--text); letter-spacing:.2px; }
  .nav-right{ display:flex; align-items:center; gap:12px; }
  .avatar{
    width:40px; height:40px; border-radius:50%;
    background:#e8eef7; color:var(--text);
    display:flex; align-items:center; justify-content:center;
    font-weight:700; font-size:0.9rem;
    border:1px solid rgba(0,0,0,0.1); overflow:hidden;
  }
  .avatar img{ width:100%; height:100%; object-fit:cover; border-radius:50%; }
  .btn-logout{
    padding:8px 12px; background:var(--btn); color:var(--btn-contrast);
    text-decoration:none; border-radius:8px; font-weight:700; border:1px solid #000; line-height:1;
  }

  /* Content container */
  .container { max-width:1400px; margin: 0 auto; padding: 0 16px; }
  main { margin-top:12px; }

  /* Sections & Cards */
  section { margin-top:16px; }
  .section-card {
    /*background: var(--card-bg);
    border:1px solid var(--border);
    border-radius: var(--radius-lg);*/
    padding:18px 20px;
  }
  section h2 { font-size:1.7rem; font-weight:800; color:var(--text); margin-bottom:8px; }
  section p { color:#333; }

  .card {
    background: var(--card-bg);
    border:1px solid var(--border);
    border-radius: var(--radius-md);
    padding:16px;
    text-align:left;
  }
  .icon { font-size:1.4rem; margin-bottom:6px; }
  .card h3 { font-size:1rem; font-weight:800; color:var(--text); margin-bottom:6px; }
  .card p { font-size:0.95rem; color:#333; margin-bottom:10px; }
  .card a{
    display:inline-block; padding:8px 12px; background:var(--btn); color:var(--btn-contrast);
    text-decoration:none; border-radius:8px; font-weight:700; border:1px solid #000; font-size:0.9rem;
  }

  /* Centered action cards (hero-style) */
  .actions {
    display: flex;
    justify-content: center;
    align-items: stretch;
    gap: 20px;
    margin-top: 12px;
    flex-wrap: wrap;
  }
  .action-card {
    background: var(--card-bg);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 20px 18px;
    width: 600px;
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
  }
  .action-card .icon {
    width: 56px; height: 56px; border-radius: 50%;
    display: grid; place-items: center;
    font-size: 1.35rem;
    margin-bottom: 10px;
    border: 1px solid var(--border);
    background: rgba(255,255,255,0.9); /* or: rgba(148,187,233,0.25) for a light tint */
  }
  .action-card h3 { font-size: 1.05rem; font-weight: 800; margin: 6px 0 8px; }
  .action-card p { color: #444; font-size: 0.96rem; margin: 0 0 12px; min-height: 42px; }
  .action-card .btn {
    display:inline-block; padding:10px 14px;
    background:var(--btn); color:var(--btn-contrast);
    text-decoration:none; border-radius:10px; font-weight:700; border:1px solid #000;
    min-width:160px;
  }

  /* Lists */
  .list { list-style:none; margin-top:6px; }
  .list li{
    background: var(--card-bg);
    border:1px solid var(--border);
    border-radius:10px;
    padding:10px 12px; font-size:0.95rem; color:#222;
  }
  .list li + li{ margin-top:8px; }
  .warning{ color:#b00020; font-weight:700; }

  /* Footer */
  footer{
    margin:16px 0 24px; text-align:center; font-size:0.92rem; color:var(--text); opacity:0.9;
  }

  /* Responsive */
  @media (max-width:768px){
    .nav-title{ font-size:1rem; }
    .btn-logout{ padding:7px 10px; }
    .actions { gap: 12px; }
    .action-card { width: 100%; }
  }
</style>
</head>
<body>

<!-- Sticky glass navbar -->
<header class="navbar">
  <div class="nav-title">Student Dashboard</div>

  <div class="nav-right">
    <div class="avatar">
      <c:choose>
        <c:when test="${not empty currentStudent}">
          <c:choose>
            <c:when test="${not empty currentStudent.photoPath}">
              <img src="${pageContext.request.contextPath}${currentStudent.photoPath}" alt="Student Photo"/>
            </c:when>
            <c:otherwise>
              <c:when test="${fn:contains(currentStudent.name,' ')}">
                ${fn:substring(currentStudent.name,0,1)}
                ${fn:substring(currentStudent.name, fn:indexOf(currentStudent.name,' ')+1, fn:indexOf(currentStudent.name,' ')+2)}
              </c:when>
              <c:otherwise>
                ${fn:substring(currentStudent.name,0,2)}
              </c:otherwise>
            </c:otherwise>
          </c:choose>
        </c:when>
        <c:otherwise>SN</c:otherwise>
      </c:choose>
    </div>

    <a class="btn-logout" href="<c:url value='/logout' />">Logout</a>
  </div>
</header>

<!-- Main content -->
<main class="container">

  <section class="section-card">
    <h2>👋 Welcome Back, ${currentStudent.name}!</h2>
    <p>Track your exams, results, warnings, and study activities. Stay organized and achieve top performance.</p>
  </section>

  <!-- Centered actions -->
  <section>
    <div class="actions">
      <div class="action-card">
        <div class="icon">✏️</div>
        <h3>Take Exam</h3>
        <p>Access upcoming and active exams.</p>
        <a class="btn" href="<c:url value='/exam/examList' />">View Exams</a>
      </div>

      <div class="action-card">
        <div class="icon">📊</div>
        <h3>Check Results</h3>
        <p>Review past performances and progress.</p>
        <a class="btn" href="<c:url value='/student/studentViewAllResult'/>">View Results</a>
      </div>
    </div>
  </section>

  <section class="section-card">
    <h2>💡 Study Tips & Motivation</h2>
    <ul class="list">
      <li>Set clear goals for each session.</li>
      <li>Take short breaks to refresh.</li>
      <li>Practice past questions regularly.</li>
      <li>Form study groups for tough topics.</li>
      <li>Review notes daily.</li>
      <li>Maintain a distraction-free environment.</li>
      <li>Understand concepts, don't just memorize.</li>
      <li>Reward yourself for achievements.</li>
    </ul>
  </section>

  <!-- Optional Achievements block (keep or remove)
  <section>
    <h2>🏆 Achievements</h2>
    <div class="cards">
      <div class="card"><h3>Top Score - Math 2025</h3><p>Achieved 95% in recent exam.</p></div>
      <div class="card"><h3>Consistency Award</h3><p>Completed all weekly practice tests.</p></div>
      <div class="card"><h3>Perfect Attendance</h3><p>No missed exams this semester.</p></div>
      <div class="card"><h3>Best Improvement</h3><p>Significant progress in Science 2025.</p></div>
    </div>
  </section>
  -->

  <footer>&copy; 2025 EyeOnU Cheating Detection System. All Rights Reserved.</footer>
</main>

</body>
</html>
