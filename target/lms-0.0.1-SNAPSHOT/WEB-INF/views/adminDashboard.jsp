<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%
  String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>EyeOnU Admin Panel</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;600&display=swap" rel="stylesheet">
<style>
/* ===== Global Reset ===== */
* { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins',sans-serif; }
body { 
    display:flex; 
    min-height:100vh; 
    background: #E3F0FB; /* light soft blue */
    color:#1E293B; 
    transition: all 0.4s ease; 
}

/* ===== Sidebar ===== */
.sidebar {
    width: 240px;
    background: #FFFFFF;
    flex-shrink:0;
    display:flex;
    flex-direction:column;
    align-items: center;       /* center all content horizontally */
    padding-top:2rem;
    box-shadow: 2px 0 12px rgba(0,0,0,0.1);
    border-radius:0 20px 20px 0;
}

.sidebar .logo {
    font-size:1.9rem;
    color:#256BBF; 
    font-weight:700;
    margin-bottom:1.5rem;
    text-align: center;
}

.avatar {
    display: flex;
    flex-direction: column;    /* stack items vertically */
    align-items: center;       /* center horizontally */
    justify-content: center;
    margin-bottom: 2rem;
}
/* ===== Delete Button ===== */
a.delete-btn {
    display: inline-block;
    background-color: #000000;
    color: white;
    padding: 0.4rem 0.9rem;
    border-radius: 8px;
    font-weight: 600;
    font-size: 0.9rem;
    text-decoration: none;
    transition: background 0.3s ease, transform 0.2s ease;
}
a.delete-btn:hover {
    background-color: #333333;
    transform: translateY(-2px);
}

.avatar img {
    width: 70px;
    height: 70px;
    border-radius: 50%;
    object-fit: cover;
    border: 3px solid #D1D5DB;
    margin-bottom: 0.8rem;
}

/* Sidebar links */
.sidebar a {
    display:flex;
    align-items:center;
    justify-content: flex-start;
    width: 90%;                /* prevent links touching edges */
    padding:1rem 1.5rem;
    gap:10px;
    color:#1E293B;
    font-weight:500;
    border-radius:12px;
    margin:0.5rem 0;
    cursor:pointer;
    transition: all 0.3s ease;
}

.sidebar a.active,
.sidebar a:hover {
    color:#FFFFFF;
    background: #94BBE9;       /* base color */
}

/* ===== Main Content ===== */
.main-content {
    flex:1;
    padding:2rem;
    overflow-y:auto;
}

/* ===== Header ===== */
.header {
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:2rem;
}
.header h1 {
    font-size:2.2rem;
    color:#256BBF;
    font-weight:700;
}
.header button {
    background:#1F2937; 
    border:none;
    padding:0.6rem 1.2rem;
    border-radius:12px;
    cursor:pointer;
    color:#fff;
    font-weight:600;
    transition: all 0.3s ease;
}
.header button:hover {
    background:#374151;
    transform: translateY(-2px);
}

/* ===== Section Titles ===== */
section h2 {
    font-size:1.6rem;
    margin-bottom:1rem;
    color:#256BBF;
    position:relative;
}
section h2::after {
    content:'';
    position:absolute;
    width:60px;
    height:4px;
    background:#94BBE9;
    bottom:-5px;
    left:0;
    border-radius:3px;
}

/* ===== Cards ===== */
.cards {
    display:flex;
    gap:1.5rem;
    flex-wrap:wrap;
    margin-bottom:2rem;
}
.card {
    flex:1;
    min-width:220px;
    background: #FFFFFF;
    padding:1.8rem 2.2rem;
    border-radius:20px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.08);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 16px 30px rgba(0,0,0,0.15);
}
.card h3 { font-size:1.2rem; margin-bottom:0.5rem; color:#256BBF; font-weight:600; }
.card .number { font-size:2.2rem; font-weight:700; color:#1E293B; }

/* ===== Table ===== */
.table-container {
    background: #FFFFFF;
    border-radius:15px;
    padding:1rem;
    overflow-x:auto;
    margin-bottom:2rem;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}
table { width:100%; border-collapse:collapse; color:#1E293B; font-weight:500; }
thead { background:#94BBE9; color:#FFFFFF; }
th, td { padding:1rem 1.2rem; text-align:left; }
tbody tr:hover { background: rgba(148,187,233,0.2); cursor:pointer; }

/* ===== Sections hide by default ===== */
section { display:none; }
section.active { display:block; }

/* ===== Responsive ===== */
@media(max-width:768px){
  body{flex-direction:column;}
  .sidebar{width:100%;display:flex;flex-direction:row;overflow-x:auto;border-radius:0;}
  .sidebar a{flex:1;justify-content:center;padding:0.8rem;}
  .main-content{padding:1rem;}
  .cards{flex-direction:column;}
}

/* ===== Forms ===== */
.form-container {
  margin-top: 1rem;
  background: #FFFFFF;
  padding: 2rem;
  border-radius: 15px;
  display: flex;
  flex-direction: column;
  gap: 1.2rem;
  box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}
.form-container label { font-weight: 600; color: #256BBF; margin-bottom: 5px; }
.form-container select {
  padding: 0.7rem;
  border-radius: 10px;
  border: 1px solid #D1D5DB;
  background: #F1F5F9;
  color: #1E293B;
  outline: none;
  margin-bottom: 25px;
  width: 100%;
}
.form-container button {
  background:#1F2937;
  border: none;
  padding: 0.7rem 1.5rem;
  border-radius: 12px;
  cursor: pointer;
  font-weight: 600;
  color: #fff;
  transition: all 0.3s ease;
}
.form-container button:hover { background:#374151; transform: translateY(-2px); }

/* ===== Feedback banners ===== */
.assign-banner.success { border: 1px solid #16A34A; background: rgba(22,163,74,.15); color:#166534; font-weight:500; border-radius:10px; padding:0.6rem 1rem; }
.assign-banner.info    { border: 1px solid #256BBF; background: rgba(37,99,235,.15); color:#1E3A8A; font-weight:500; border-radius:10px; padding:0.6rem 1rem; }
.assign-banner.error   { border: 1px solid #DC2626; background: rgba(220,38,38,.15); color:#B91C1C; font-weight:500; border-radius:10px; padding:0.6rem 1rem; }

</style>
</head>

<body>
<div class="sidebar">
    <div class="logo">EyeOnU</div>
    <div class="avatar">
        <c:choose>
            <c:when test="${not empty currentAdmin}">
                <c:choose>
                    <c:when test="${not empty currentAdmin.photoPath}">
                        <img src="${pageContext.request.contextPath}${currentAdmin.photoPath}" alt="Admin Photo"/>
                    </c:when>
                    <c:otherwise>
                        ${fn:substring(currentAdmin.name,0,2)}
                    </c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>AN</c:otherwise>
        </c:choose>
    </div>
    <!-- Make 'active' conditional based on flash attribute -->
    <a class="${empty activeSection || activeSection eq 'dashboard' ? 'active' : ''}" data-target="dashboard">Dashboard</a>
    <a class="${activeSection eq 'add-assignment' ? 'active' : ''}" data-target="add-assignment">Assign Teachers</a>
    <a class="${activeSection eq 'view-assignments' ? 'active' : ''}" data-target="view-assignments">View Assignments</a>
</div>

<div class="main-content">
    <div class="header">
        <h1>Admin Panel</h1>
        <button onclick="if(confirm('Are you sure you want to Logout?')) window.location.href='${pageContext.request.contextPath}/logout'">Logout</button>
    </div>

    <!-- Dashboard Cards -->
    <section id="dashboard" class="${empty activeSection || activeSection eq 'dashboard' ? 'active' : ''}">
        <h2>Dashboard Overview</h2>
        <div class="cards">
            <div class="card"><h3>Total Users</h3><p class="number">${totalUsers}</p></div>
            <div class="card"><h3>Exams Scheduled</h3><p class="number">${totalExams}</p></div>
            <div class="card"><h3>Detected Cheating</h3><p class="number">${detectedCheating}</p></div>
        </div>
    </section>

    <!-- Add Assignment Section -->
	<section id="add-assignment" class="${activeSection eq 'add-assignment' ? 'active' : ''}">
	  <h2>Assign Class to Teacher</h2>
	
	  <!-- error/info banners -->
	  <div id="limitMsg" style="display:none; margin:8px 0; padding:8px 12px; background:rgba(255,0,0,0.15); border:1px solid rgba(255,0,0,0.35); border-radius:8px;">
	    This teacher already has 4 classes. You cannot assign more.
	  </div>
	  <c:if test="${not empty assign_success}">
	    <div class="assign-banner success">${assign_success}</div>
	  </c:if>
	  <c:if test="${not empty assign_info}">
	    <div class="assign-banner info">${assign_info}</div>
	  </c:if>
	  <c:if test="${not empty assign_error}">
	    <div class="assign-banner error">${assign_error}</div>
	  </c:if>
	
	  <div class="form-container">
	    <form action="${pageContext.request.contextPath}/assignClasses" method="post">
	      <c:if test="${_csrf != null}">
	        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
	      </c:if>
	
	      <label for="teacherSelect">Teacher:</label><br/>
	      <select id="teacherSelect" name="teacherId" required>
	        <option value="">-- Select Teacher --</option>
	        <c:forEach var="t" items="${teachers}">
	          <option value="${t.teacherId}">${t.name}</option>
	        </c:forEach>
	      </select>
		  <br/>
	      <label for="classSelect">Class:</label><br/>
	      <select id="classSelect" name="classId" required>
	        <option value="">-- Select Class --</option>
	        <c:forEach var="c" items="${classes}">
	          <option value="${c.classId}">${c.year} year-${c.sectionOrMajor}</option>
	        </c:forEach>
	      </select>
		  <br/>
	      <label for="subjectSelect">Subject:</label><br/>
	      <select id="subjectSelect" name="subjectId" required>
	        <option value="">-- Select Subject --</option>
	      </select>
		  <br/>
	      <button type="submit">Assign Class</button>
	    </form>
	  </div>
	</section>
	

    <!-- View Assignments Section -->
    <section id="view-assignments" class="${activeSection eq 'view-assignments' ? 'active' : ''}">
	    <h2>Current Teaching Assignments</h2>
	
	    <!-- messages for view-assignments -->
		<c:if test="${not empty delete_success}">
		  <div class="delete-banner" style="margin:8px 0; padding:8px; border:1px solid #1b5e20; background:rgba(27,94,32,.15); border-radius:8px;">
		    ${delete_success}
		  </div>
		</c:if>
		<c:if test="${not empty delete_error}">
		  <div class="delete-banner" style="margin:8px 0; padding:8px; border:1px solid #b71c1c; background:rgba(183,28,28,.15); border-radius:8px;">
		    ${delete_error}
		  </div>
		</c:if>


	
	    <div class="table-container">
	        <table>
	            <thead>
	            <tr>
	                <th>Teacher</th>
	                <th>Year</th>
	                <th>Class/Major</th>
	                <th>Subject</th>
	                <th>Action</th>
	            </tr>
	            </thead>
	            <tbody>
	            <c:forEach var="a" items="${assignments}">
	                <tr>
	                    <td>${a.teacherName}</td>
						<td>${a.classYear} year</td>
	                    <td>${a.className}</td>
	                    <td>${a.subjectName}</td>
	                    <td>
	                       <a href="${pageContext.request.contextPath}/deleteAssignment/${a.assignmentId}" 
   class="delete-btn" 
   onclick="return confirm('Are you sure you want to delete?')">Delete</a>

	                    </td>
	                </tr>
	            </c:forEach>
	            </tbody>
	        </table>
	    </div>
	</section>

</div>

<script>
/* ===== Cached DOM ===== */
const links      = document.querySelectorAll('.sidebar a');
const sections   = document.querySelectorAll('section');
const ctx        = '<%= ctx %>';

const teacherSel = document.getElementById('teacherSelect');
const classSel   = document.getElementById('classSelect');
const subjectSel = document.getElementById('subjectSelect');
const limitMsg   = document.getElementById('limitMsg');

let currentFacultyId = null;

/* ===== Which section to activate? Prefer URL hash, then server, then dashboard ===== */
const urlActive     = (location.hash || '').replace('#','').trim();
const serverActive  = ('<c:out value="${activeSection}"/>' || '').trim();
const initialActive = urlActive || serverActive || 'dashboard';

function activateSection(id) {
  // toggle CSS classes
  links.forEach(l => l.classList.remove('active'));
  sections.forEach(s => s.classList.remove('active'));
  const link    = document.querySelector('.sidebar a[data-target="' + id + '"]');
  const section = document.getElementById(id);
  if (link)    link.classList.add('active');
  if (section) section.classList.add('active');
}

/* Activate on load using the decided section */
activateSection(initialActive);

/* ===== Tab switching (sidebar) — also keep the URL hash in sync ===== */
links.forEach(link => {
  link.addEventListener('click', (e) => {
    const target = link.getAttribute('data-target');
    activateSection(target);

    // keep hash so reload & back/forward land on the same tab
    if (history.pushState) {
      history.pushState(null, '', '#' + target);
    } else {
      location.hash = target;
    }

    // optional: when entering add tab, clear banners
    if (target === 'add-assignment') {
      clearDeleteBanners();
      clearAssignBanners();
    }
  });
});

/* ===== Banner helpers ===== */
function clearAssignBanners() {
  document.querySelectorAll('.assign-banner').forEach(el => { el.style.display = 'none'; });
  hideLimit();
}
function clearDeleteBanners() {
  document.querySelectorAll('.delete-banner').forEach(el => { el.style.display = 'none'; });
}

/* ===== Limit banner helpers ===== */
function showLimit() { if (limitMsg) limitMsg.style.display = 'block'; }
function hideLimit() { if (limitMsg) limitMsg.style.display = 'none'; }

/* ===== Subject select helpers ===== */
function resetSubjects() {
  if (subjectSel) subjectSel.innerHTML = '<option value="">-- Select Subject --</option>';
}

async function loadSubjectsByFaculty(facultyId) {
  try {
    const r = await fetch(ctx + '/api/subjectsByFaculty?facultyId=' + encodeURIComponent(facultyId));
    const list = await r.json();
    resetSubjects();
    if (Array.isArray(list)) {
      for (const s of list) {
        const opt = document.createElement('option');
        opt.value = s.id;               // Subject_ID
        opt.textContent = s.id + ' - ' + s.name;
        subjectSel.appendChild(opt);
      }
    }
  } catch (e) {
    console.error('Failed to load subjects', e);
  }
}

/* ===== Change handlers ===== */
async function onTeacherChange() {
  clearAssignBanners();
  resetSubjects();
  hideLimit();

  const tid = teacherSel && teacherSel.value ? teacherSel.value : null;
  if (!tid) { currentFacultyId = null; return; }

  try {
    // 1) Faculty
    const r = await fetch(ctx + '/api/teachers/' + tid + '/faculty');
    const j = await r.json();
    currentFacultyId = (j && typeof j.facultyId !== 'undefined') ? j.facultyId : null;

    // 2) Remaining slots (4-class max)
    const r2 = await fetch(ctx + '/api/teachers/' + tid + '/remaining-class-slots');
    const j2 = await r2.json();
    const remaining = (j2 && typeof j2.remaining !== 'undefined') ? j2.remaining : 4;
    if (remaining <= 0) showLimit();

    // 3) If class already chosen, populate subjects
    if (classSel && classSel.value && currentFacultyId != null) {
      await loadSubjectsByFaculty(currentFacultyId);
    }
  } catch (e) {
    console.error('Failed to fetch teacher info', e);
  }
}

async function onClassChange() {
  clearAssignBanners();
  resetSubjects();
  if (!classSel || !classSel.value || currentFacultyId == null) return;
  await loadSubjectsByFaculty(currentFacultyId);
}

/* ===== Wire events ===== */
if (teacherSel) teacherSel.addEventListener('change', onTeacherChange);
if (classSel)   classSel.addEventListener('change', onClassChange);
if (subjectSel) subjectSel.addEventListener('change', clearAssignBanners);

/* ===== On load ===== */
window.addEventListener('DOMContentLoaded', async () => {
  // If a teacher was preselected (after server-side validation), refresh subjects & cap
  if (teacherSel && teacherSel.value) {
    await onTeacherChange();
  }
  // Auto-hide any server banners after 6s
  const toHide = document.querySelectorAll('.assign-banner, .delete-banner');
  if (toHide.length) {
    setTimeout(() => { toHide.forEach(el => el.style.display = 'none'); }, 6000);
  }
});
</script>

</body>
</html>
