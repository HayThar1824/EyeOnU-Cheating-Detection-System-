<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Assign Marks</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    /* ===== Reset & Base ===== */
    *{margin:0;padding:0;box-sizing:border-box;font-family:'Inter',sans-serif}
    html,body{height:100%;background:#94BBE9;color:#000}

    /* ===== Layout ===== */
    .dashboard{display:flex;min-height:100vh}

    /* ===== Sidebar ===== */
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

    /* ===== Main ===== */
    .main{flex:1;padding:30px;display:flex;flex-direction:column;gap:20px}

    /* ===== Header ===== */
    header{
      display:flex;justify-content:space-between;align-items:center;gap:10px;padding-right:10px
    }
    .menu-btn{
      display:none;padding:6px 10px;border:1px solid #000;border-radius:7px;
      background:#fff;font-weight:700;cursor:pointer;font-size:13px
    }
    .logout-btn{
      padding:8px 16px;background:#000;color:#fff;font-weight:600;font-size:14px;
      border:none;border-radius:5px;cursor:pointer;
      transition:background-color .3s ease,box-shadow .3s ease,transform .2s ease
    }
    .logout-btn:hover{background:#222;box-shadow:0 0 6px rgba(0,0,0,.3);transform:translateY(-1px)}
    .logout-btn:active{transform:scale(.97)}

    /* ===== Content ===== */
    h1{font-size:clamp(20px,2.0vw,24px);margin-bottom:10px;color:#000}
    .meta{font-size:clamp(13px,1.6vw,16px);margin:2px 0}
    .content{max-width:900px;margin:0 auto;width:100%}

    /* Answer block */
    .answer-box{
      margin-top:12px;background:#fff;border:2px solid #000;border-radius:12px;
      padding:14px;max-height:35vh;overflow:auto;line-height:1.5
    }

    /* ===== Form ===== */
    form{
      background:#fff;padding:20px;border-radius:12px;width:100%;
      border:2px solid #000;margin-top:16px
    }
    label{font-weight:700;display:block;margin-bottom:8px}
    input[type="number"]{
      width:100%;padding:10px;border:1px solid #000;border-radius:8px;margin-bottom:12px;font-size:15px
    }
    button[type="submit"]{
      background:#000;color:#fff;border:none;padding:10px 16px;border-radius:8px;
      cursor:pointer;font-weight:700;font-size:14px
    }
    button[type="submit"]:hover{background:#333}
    strong{color:#b00020}

    /* ===== Responsive ===== */
    @media(max-width:992px){
      .main{padding:20px}
      .sidebar{width:230px}
    }

    /* Off-canvas sidebar on mobile */
    @media(max-width:720px){
      .dashboard{position:relative}
      .sidebar{
        position:fixed;inset:0 auto 0 0;width:min(78%,260px);
        transform:translateX(-100%);transition:transform .25s ease;z-index:1000;
        box-shadow:0 12px 30px rgba(0,0,0,.25)
      }
      .sidebar.open{transform:translateX(0)}
      header{flex-wrap:wrap;gap:10px;padding-right:0}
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
  <!-- Sidebar Nav -->
  <nav class="sidebar" aria-label="Teacher navigation">
    <h2>Teacher</h2>
    <ul>
      <li><a href="${pageContext.request.contextPath}/teacherDashboard">🏫 Dashboard</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}">✏ Create Question</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/view-results">📊 View Results</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/manage-exams">🔍 Manage exam</a></li>
      <li><a class="active" href="${pageContext.request.contextPath}/teacher/paymark-list">📝 Give Results</a></li>
    </ul>
  </nav>

  <!-- Main -->
  <main class="main">
    <!-- Header -->
    <header>
      <!-- NEW: mobile menu button -->
      <button class="menu-btn" type="button" onclick="toggleSidebar()" aria-label="Open Menu">☰ Menu</button>

      <div style="flex:1"></div>

      <button class="logout-btn"
              onclick="if(confirm('Are you sure you want to logout?')) window.location.href='${pageContext.request.contextPath}/logout'">
        Logout
      </button>
    </header>

    <!-- Content -->
    <div class="content">
      <h1>Mark Essay Answer</h1>
      <p class="meta">Student: ${answer.studentName}</p>
      <p class="meta">Test: ${answer.testTitle}</p>

      <!-- Scrollable answer box -->
      <div class="answer-box">
        ${answer.answerText}
      </div>

      <c:if test="${!alreadyMarked}">
        <form action="" method="post">
          <label for="marks">Enter Marks:</label>
          <input id="marks" type="number" step="0.01" name="marks" required min="0">
          <button type="submit">Save</button>
        </form>
      </c:if>

      <c:if test="${alreadyMarked}">
        <p class="meta"><strong>This submission has already been marked.</strong></p>
        <p class="meta">Marks: ${answer.totalScore}</p>
      </c:if>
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
