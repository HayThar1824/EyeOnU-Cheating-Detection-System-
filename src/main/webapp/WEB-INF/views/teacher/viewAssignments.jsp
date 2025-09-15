<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Teaching Assignments</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Inter', sans-serif;
}
body {
  background: #94BBE9; /* Base color */
  color: #000;
  min-height: 100vh;
}

/* Header */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 30px;
  background: #fff;
  border-bottom: 2px solid #000;
}
header h1 {
  font-size: 1.8rem;
  color: #000;
}
header a {
  padding: 8px 16px;
  background: #000;
  color: #fff;
  border-radius: 6px;
  font-weight: 600;
  text-decoration: none;
}
header a:hover {
  background: #333;
}

/* Section */
section {
  padding: 30px;
}
section h2 {
  font-size: 1.5rem;
  margin-bottom: 20px;
  color: #000;
}

/* Assignments Grid */
.assignments {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(260px,1fr));
  gap: 20px;
}
.card {
  background: #fff;
  border: 1px solid #000;
  border-radius: 8px;
  padding: 20px;
  text-align: center;
}
.card h3 {
  font-size: 1.2rem;
  margin-bottom: 10px;
  color: #000;
}
.card p {
  font-size: 0.95rem;
  color: #333;
  margin-bottom: 8px;
}
.card a {
  display: inline-block;
  margin-top: 10px;
  padding: 6px 12px;
  background: #000;
  border-radius: 6px;
  color: #fff;
  font-weight: 600;
  text-decoration: none;
}
.card a:hover {
  background: #333;
}
.delete-btn {
  display: inline-block;
  margin-top: 10px;
  padding: 6px 14px;
  background: #000;       /* Black background */
  color: #fff;            /* White text */
  border-radius: 6px;
  font-weight: 600;
  text-decoration: none;
  transition: background 0.2s ease;
}

.delete-btn:hover {
  background: #000;       /* Still black on hover */
  color: #fff;            /* Still white text */
}


/* Footer */
footer {
  text-align: center;
  padding: 20px;
  color: #000;
  font-size: 0.9rem;
  background: #fff;
  border-top: 2px solid #000;
  margin-top: 30px;
}
</style>
</head>
<body>

<header>
  <h1>Teaching Assignments</h1>
  <a href="<c:url value='/assignClass'/>">
    ➕ New Assignment
  </a>
</header>

<section>
  <h2>📚 Current Assignments</h2>
  <div class="assignments">
    <c:forEach var="a" items="${assignments}">
      <div class="card">
        <h3>Assignment #${a.assignmentId}</h3>
        <p><strong>Teacher:</strong> ${a.teacherId}</p>
        <p><strong>Class:</strong> ${a.classId}</p>
        <!-- In your card -->
<a href="<c:url value='/deleteAssignment/${a.assignmentId}'/>" 
   class="delete-btn"
   onclick="return confirm('Are you sure you want to delete this assignment?');">
   🗑 Delete
</a>

      </div>
    </c:forEach>
  </div>
</section>

<footer>&copy; 2025 LMS Teaching Assignment System. All Rights Reserved.</footer>

<script>
const cards = document.querySelectorAll('.card');
function showOnScroll(){
  const trigger=window.innerHeight*0.85;
  cards.forEach((c,i)=>{if(c.getBoundingClientRect().top<trigger){setTimeout(()=>c.classList.add('show'),i*120);}});
}
window.addEventListener('scroll',showOnScroll);
window.addEventListener('load',showOnScroll);
</script>

</body>
</html>
