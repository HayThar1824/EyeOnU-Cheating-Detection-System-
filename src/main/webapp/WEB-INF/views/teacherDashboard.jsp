<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Teacher Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
/* Reset */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Inter', sans-serif;
}
body {
  background: #94BBE9; /* light blue like student dashboard */
  color: #0a1a2b;
}

/* Layout */
.dashboard {
  display: flex;
  min-height: 100vh;
}

/* Sidebar */
.sidebar {
  width: 250px;
  background-color: #d0e2f9;
  padding: 30px 20px;
  display: flex;
  flex-direction: column;
  border-right: 1px solid #ccc;
}
.sidebar h2 {
  font-size: 1.5rem;
  color: #0a1a2b;
  margin-bottom: 30px;
}
.sidebar ul {
  list-style: none;
}
.sidebar ul li {
  margin-bottom: 15px;
}
.sidebar ul li a {
  text-decoration: none;
  color: #0a1a2b;
  font-weight: 600;
  padding: 10px 15px;
  display: block;
  border-radius: 10px;
  transition: background 0.3s ease;
}
.sidebar ul li a:hover,
.sidebar ul li a.active {
  background-color: #c2d9f2;
}

/* Main Content */
.main {
  flex: 1;
  padding: 30px;
}

/* Header */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

/* New class to group avatar and logout */
.user-box {
  display: flex;
  align-items: center;
  gap: 15px;
}


/* Avatar */
.avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background-color: #94BBE9;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  color: white;
  font-size: 18px;
  margin-right: 15px;
}
.avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  border-radius: 50%;
}

/* Logout Button */
button.card {
  padding: 8px 16px;
  background-color: #000;
  color: white;
  border: none;
  border-radius: 10px;
  font-weight: bold;
  cursor: pointer;
}
button.card:hover {
  background-color: #333;
}

/* Cards Section */
.cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 25px;
  margin-bottom: 40px;
}
.card {
  background: white;
  border-radius: 16px;
  padding: 20px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  transition: transform 0.2s ease;
  color: #0a1a2b;
  text-decoration: none;
}
.card:hover {
  transform: translateY(-5px);
}
.card .icon {
  background-color: #94BBE9;
  color: #0a1a2b;
  border-radius: 50%;
  width: 45px;
  height: 45px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 18px;
  margin-bottom: 10px;
}
.card h3 {
  font-size: 1.2rem;
  font-weight: 700;
}
.card p {
  font-size: 0.95rem;
  margin-top: 6px;
  color: #333;
}

/* Info Section */
.info {
  background-color: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}
.info h2 {
  font-size: 1.5rem;
  margin-bottom: 12px;
}
.info p {
  color: #333;
  font-size: 1rem;
  line-height: 1.6;
}

/* Footer */
footer {
  text-align: center;
  padding: 15px;
  background-color: #c2d9f2;
  font-size: 0.9rem;
  color: #0a1a2b;
  margin-top: 40px;
  border-top: 1px solid #ccc;
}
/* ========== Responsive ========== */
@media (max-width: 1024px){
  .main{padding:24px;}
  .sidebar{width:220px;}
}
@media (max-width: 820px){
  .main{padding:20px;}
  .cards{gap:20px;}
}
@media (max-width: 720px){
  /* Off-canvas sidebar */
  .dashboard{position:relative;}
  .sidebar{
    position:fixed;inset:0 auto 0 0;width:min(80%,280px);
    transform:translateX(-100%);transition:transform .25s ease;
    z-index:1000;box-shadow:0 12px 30px rgba(0,0,0,.25);
  }
  .sidebar.open{transform:translateX(0);}
  .menu-btn{display:inline-block;}
  .main{padding:16px;}
  header{margin-bottom:20px;}
  /* backdrop overlay */
  .backdrop{display:none;position:fixed;inset:0;background:rgba(0,0,0,.35);z-index:900;}
  .backdrop.show{display:block;}
  /* footer spacing on small screens */
  footer{padding:12px;}
}
@media (max-width: 480px){
  .user-box{gap:10px;}
  .avatar{width:44px;height:44px;font-size:16px;}
  button.card{padding:8px 12px;}
}

</style>
</head>
<body>



<div class="dashboard">
  <nav class="sidebar">
    <h2>Teacher</h2>
    <ul>
      <li><a href="${pageContext.request.contextPath}/teacher/teacherDashboard" class="active">🏫 Dashboard</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}">✏ Create Question</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/view-results">📊 View Results</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/manage-exams">🔍 Manage exam</a></li>
      <li><a href="${pageContext.request.contextPath}/teacher/paymark-list">📝 Give Results</a></li>
     
     
    </ul>
  </nav>

  <main class="main">
    <header>
      <h1>Teacher Dashboard</h1>
<!-- Avatar and Logout -->
      <!-- Avatar -->
       <div class="user-box">
      <div class="avatar">     
		<c:choose>
  		<c:when test="${not empty currentTeacher}">
  			<c:choose>
  			<c:when test="${not empty currentTeacher.photoPath}">
  				<img src="${pageContext.request.contextPath}${currentTeacher.photoPath}" width="80" height="80" alt="Teacher Photo"/>
  			</c:when>
    		<c:otherwise>
      		<c:when test="${fn:contains(currentTeacher.name,' ')}">
        		${fn:substring(currentTeacher.name,0,1)}
        		${fn:substring(currentTeacher.name, fn:indexOf(currentTeacher.name,' ')+1, fn:indexOf(currentTeacher.name,' ')+2)}
      		</c:when>
      		<c:otherwise>
        		${fn:substring(currentTeacher.name,0,2)}
      		</c:otherwise>
    		</c:otherwise>
  			</c:choose>
  			</c:when>
  		<c:otherwise>
    		TN
  		</c:otherwise>
		</c:choose>
  	</div>    
  			<button class="card"
  			
  			onclick="if(confirm('Are you sure you want to logout?')) window.location.href='${pageContext.request.contextPath}/logout'">Logout</button>
  			</div>
  	
  	</header>

    <section class="cards">
<a href="${pageContext.request.contextPath}/teacher/create-test?teacherId=${sessionScope.loggedInUser.teacherId}" class="card">
        <div class="icon">Q</div>
        <h3>Create Question</h3>
        <p>Design, edit, and manage exam questions efficiently.</p>
      </a>

<a href="${pageContext.request.contextPath}/teacher/view-results" class="card">
        <div class="icon">R</div>
        <h3>View Results</h3>
        <p>Access student scores and performance data.</p>
      </a>
      <a href="${pageContext.request.contextPath}/teacher/manage-exams" class="card">
    <div class="icon">G</div>
    <h3>Manage Exam</h3>
    <p>Drop the exam.</p>
</a>      
<a href="${pageContext.request.contextPath}/teacher/paymark-list" class="card">
        <div class="icon">G</div>
        <h3>Give Results</h3>
        <p>Assign grades and provide timely feedback.</p>
      </a>

      

      
    </section>

    <aside class="info">
      <h2>Dashboard Overview</h2>
      <p>Manage all teaching activities including exams, grading, and student monitoring with a professional interface. Everything is centralized for efficient classroom management.</p>
    </aside>
  </main>
</div>

<footer>&copy; 2025 EyeOnU Cheating Detection System. All Rights Reserved.</footer>

</body>
</html>
