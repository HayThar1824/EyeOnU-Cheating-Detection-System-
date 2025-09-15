<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Test - Teacher</title>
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
            display:flex;justify-content:space-between;align-items:center;
            gap:10px;padding-right:10px
        }
        .right-tools{display:flex;align-items:center;gap:10px}

        .logout-btn{
            padding:8px 16px;background-color:#000;color:#fff;font-weight:600;font-size:14px;
            border:none;border-radius:5px;cursor:pointer;
            transition:background-color .3s ease,box-shadow .3s ease,transform .2s ease
        }
        .logout-btn:hover{background-color:#222;box-shadow:0 0 6px rgba(0,0,0,.3);transform:translateY(-1px)}
        .logout-btn:active{transform:scale(.97)}

        /* ===== Form Card ===== */
        .form-card{
            background:#fff;border:2px solid #000;border-radius:12px;
            width:100%;max-width:900px;margin:0 auto 24px;padding:24px
        }
        .form-card h2{margin-bottom:16px;text-align:center}
        label{display:block;margin:10px 0 6px;font-weight:700}
        input[type="text"],input[type="date"],select{
            width:100%;padding:12px;border-radius:8px;border:1px solid #000;
            background:#f5f9ff;color:#000;font-size:16px;outline:none;margin-bottom:12px
        }
        button[type="submit"]{
            width:100%;padding:12px;background:#000;color:#fff;font-weight:700;
            border:none;border-radius:10px;cursor:pointer;transition:background .3s ease
        }
        button[type="submit"]:hover{background:#333}

        .error-message{color:#fff;background:#b00020;padding:10px;border-radius:8px;text-align:center;margin:10px 0}

        /* ===== Responsive goodies (match Pay Marks page) ===== */

        /* Fluid fonts */
        h1{font-size:clamp(20px,2.0vw,24px)}
        label, input, select, button, .logout-btn{font-size:clamp(12px,1.4vw,15px)}

        /* Form grid on wider screens */
        .grid{
            display:grid;grid-template-columns:1fr 1fr;gap:16px
        }
        .grid .full{grid-column:1 / -1}

        /* Tablet */
        @media (max-width: 992px){
            .main{padding:20px}
            .sidebar{width:230px}
            .grid{grid-template-columns:1fr}
        }

        /* Mobile: off-canvas sidebar + menu button */
        @media (max-width: 720px){
            .dashboard{position:relative}

            .sidebar{
                position:fixed;inset:0 auto 0 0;width:min(78%,260px);
                transform:translateX(-100%);transition:transform .25s ease;z-index:1000;
                box-shadow:0 12px 30px rgba(0,0,0,.25)
            }
            .sidebar.open{transform:translateX(0)}

            header{flex-wrap:wrap;gap:10px;padding-right:0}
            .main{padding:16px}

            .menu-btn{
                display:inline-block !important;padding:6px 10px;border:1px solid #000;border-radius:7px;
                background:#fff;font-weight:700;cursor:pointer;font-size:13px
            }
            .logout-btn{padding:8px 12px}
        }

        /* Backdrop */
        .backdrop{display:none;position:fixed;inset:0;background:rgba(0,0,0,.35);z-index:900}
        .backdrop.show{display:block}
    </style>
</head>
<body>

<div class="dashboard">
    <!-- Sidebar -->
    <nav class="sidebar">
        <h2>Teacher</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/teacherDashboard">🏫 Dashboard</a></li>
            <li>
                <a class="active"
                   href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}">
                    ✏ Create Question
                </a>
            </li>
            <li><a href="${pageContext.request.contextPath}/teacher/view-results">📊 View Results</a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/manage-exams">🔍 Manage exam</a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/paymark-list">📝 Give Results</a></li>
        </ul>
    </nav>

    <!-- Main -->
    <main class="main">
        <!-- Header -->
        <header>
            <button class="menu-btn" type="button" onclick="toggleSidebar()" aria-label="Open Menu" style="display:none;">☰ Menu</button>
            <h1>Create New Test</h1>
            <div class="right-tools">
                <button class="logout-btn"
                        onclick="if(confirm('Are you sure you want to logout?')) window.location.href='${pageContext.request.contextPath}/logout'">
                    Logout
                </button>
            </div>
        </header>

        <!-- Form -->
        <section class="form-card">
            <h2>Test Details</h2>

            <form:form action="${pageContext.request.contextPath}/teacher/create-test" method="post" modelAttribute="test">
                <form:hidden path="teacherId" value="${currentTeacher.teacherId}" />

                <c:if test="${not empty error}">
                    <div class="error-message">${error}</div>
                </c:if>

                <!-- Two-column grid on desktop, single column on mobile -->
                <div class="grid">
                    <div class="full">
                        <label for="subjectId">Select Subject</label>
                        <form:select path="subjectId" id="subjectId" required="true">
                            <form:option value="" label="--Select Subject--" />
                            <c:forEach var="s" items="${assignedSubjects}">
                                <form:option value="${s.subjectId}" label="${s.name}" />
                            </c:forEach>
                        </form:select>
                    </div>

                    <div class="full">
                        <label for="classId">Select Class</label>
                        <form:select path="classId" id="classId" required="true">
                            <form:option value="" label="--Select Class--" />
                            <c:forEach var="c" items="${assignedClasses}">
                                <form:option value="${c.classId}" label="${c.year} - ${c.sectionOrMajor}" />
                            </c:forEach>
                        </form:select>
                    </div>

                    <div>
                        <label for="testTitle">Test Title</label>
                        <form:input path="testTitle" id="testTitle" required="true" />
                    </div>

                    <div>
                        <label for="date">Test Date</label>
                        <form:input path="date" id="date" type="date" required="true" />
                    </div>

                    <div class="full">
                        <button type="submit">Create Test</button>
                    </div>
                </div>
            </form:form>
        </section>
    </main>
</div>

<div class="backdrop" onclick="toggleSidebar()" aria-hidden="true"></div>

<script>
  // Show the menu button only on small screens where CSS sets it visible
  function toggleSidebar(){
      const sb = document.querySelector('.sidebar');
      const bd = document.querySelector('.backdrop');
      const isOpen = sb.classList.toggle('open');
      if (bd) bd.classList.toggle('show', isOpen);
  }
</script>

</body>
</html>
