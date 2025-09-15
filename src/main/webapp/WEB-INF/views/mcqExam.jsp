<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title><c:out value="${test.testTitle}"/></title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <base href="${pageContext.request.contextPath}/" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    <style>
:root {
    --bg: #94BBE9;       /* Page background */
    --panel: #94BBE9;    /* Topbar color */
    --border: #000;      /* Borders */
    --muted: #444;       /* Muted text */
    --brand: #000;       /* Primary buttons */
}

html, body {
    height: 100%;
    background: var(--bg);
    color: #000;
    margin: 0;
    font-family: 'Inter', sans-serif;
}

/* Cards */
.card {
    background: #c2d9f2;  /* Light card background */
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 15px;
    margin-bottom: 15px;
}

/* Buttons */
.btn-primary {
    background: #000000;
    border: none;
    color: #fff;
    padding: 10px 16px;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
}
.btn-primary:hover {
    background: #333;   /* Flat hover */
}

/* Form controls (radio, check, textarea) */
.form-check-input:checked {
    background-color: var(--brand);
    border-color: var(--brand);
}
.form-control {
    background: #fff;
    color: #000;
    border: 1px solid var(--border);
    border-radius: 8px;
    padding: 10px;
    width: 100%;
    margin-bottom: 10px;
    font-size: 14px;
    outline: none;
}

/* Muted / warning texts */
.muted {
    color: var(--muted);
}
.danger {
    color: #f87171;
    font-weight: 600;
}

/* Fixed top proctor bar */
.proctor-topbar {
    position: fixed;
    top: 0; left: 0; right: 0;
    z-index: 4000;
    background: var(--panel);
    border-bottom: 1px solid var(--border);
    padding: 8px 0;
    padding-top: max(8px, env(safe-area-inset-top));
    box-shadow: none; /* Remove shadow / animation */
}

body {
    --topbar-h: 280px;
}

.main-wrap {
    padding-top: var(--topbar-h);
}

.card:last-of-type {
    margin-bottom: 100px;
}

/* Webcam preview */
.cam-big {
    width: 320px;
    height: 240px;
    border-radius: 12px;
    border: 1px solid var(--border);
    object-fit: cover;
    background: #000;
    flex-shrink: 0;
}

/* Proctor status text */
.proctor-status {
    font-size: 0.95rem;
    color: #000;
}
.proctor-status .danger {
    color: #f87171;
    font-weight: 600;
}

/* Remove all transitions / animations globally */
* {
    transition: none !important;
    box-shadow: none !important;
}
</style>
    
  </style>
</head>
<body>

<!-- Fixed top proctor bar -->
<div class="proctor-topbar">
  <div class="container d-flex align-items-center gap-3">
    <video id="cam" class="cam-big" autoplay playsinline></video>
    <div class="flex-grow-1">
      <div class="proctor-status d-flex align-items-center gap-2" id="proctorStatus">
        <div class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></div>
        <div>
          <strong>Proctoring active.</strong>
          <span id="proctorMsg" class="ms-1">Keep your face centered and only you in frame.</span>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Main page content -->
<div class="main-wrap">
  <div class="container p-4">
    <h2 class="mb-1"><c:out value="${test.testTitle}"/></h2>
    <p class="muted mb-3">
      Student: <strong><c:out value="${student.name}"/></strong>
      &nbsp;|&nbsp; Class <strong><c:out value="${student.classId}"/></strong>
    </p>

    <!-- Exam form -->
    <c:url var="submitBase" value="/exam/submit"/>
    <form method="post"
          action="${submitBase}/${test.testId}?studentId=${student.studentId}"
          class="mt-3" id="examForm">

      <!-- server timing + CSRF -->
      <input type="hidden" name="startedAtServerMs" value="<c:out value='${startedAtServerMs}'/>" />
      <c:if test="${not empty _csrf}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
      </c:if>

      <!-- termination flags (filled by proctor JS if needed) -->
      <input type="hidden" name="terminated" id="terminatedFlag" value="false">
      <input type="hidden" name="cheat_reason" id="cheatReason" value="">
      <input type="hidden" name="terminated_at" id="terminatedAt" value="">

      <!-- MCQs -->
      <c:forEach var="q" items="${questions}" varStatus="st">
        <div class="card mb-3">
          <div class="card-body">
            <p class="mb-2"><strong>Q<c:out value="${st.index + 1}"/>:</strong>
              <c:out value="${q.questionText}"/></p>

            <div class="form-check">
              <input class="form-check-input" type="radio" name="answer_${q.id}" id="a_${q.id}" value="A">
              <label class="form-check-label" for="a_${q.id}">A. <c:out value="${q.optionA}"/></label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="answer_${q.id}" id="b_${q.id}" value="B">
              <label class="form-check-label" for="b_${q.id}">B. <c:out value="${q.optionB}"/></label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="answer_${q.id}" id="c_${q.id}" value="C">
              <label class="form-check-label" for="c_${q.id}">C. <c:out value="${q.optionC}"/></label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="answer_${q.id}" id="d_${q.id}" value="D">
              <label class="form-check-label" for="d_${q.id}">D. <c:out value="${q.optionD}"/></label>
            </div>
          </div>
        </div>
      </c:forEach>

      <button class="btn btn-primary" type="submit" id="submitBtn">Submit</button>
    </form>
  </div>
</div>

<!-- Hidden canvas buffer for frame snapshots -->
<canvas id="frame" width="320" height="240" style="display:none;"></canvas>

<!-- Proctor + exam config (safe via c:out) -->
<script>
  var PROCTOR_URL = '<c:out value="${proctorUrl}"/>';
  var SESSION_ID  = '<c:out value="${sessionId}"/>';
  var STUDENT_ID  = <c:out value="${student.studentId}"/>;
  var TEST_ID     = <c:out value="${test.testId}"/>;

  // For telemetry logger
  const EXAM_ID = TEST_ID;
  const USER_ID = STUDENT_ID;
</script>

<!-- Layout helper: measure fixed bar height and push content down -->
<script>
  (function setTopbarOffset(){
    var bar = document.querySelector('.proctor-topbar');
    function apply(){
      if (!bar) return;
      var h = bar.offsetHeight;
      document.body.style.setProperty('--topbar-h', (h || 0) + 'px');
    }
    apply();
    window.addEventListener('resize', apply);
  })();
</script>

<!-- Telemetry logger (/exam/log) + deterrents (context menu/shortcuts) -->
<script>
(function(){
  function logEvent(type, extraObj = {}) {
    const payload = {
      examId: EXAM_ID,
      userId: USER_ID,
      type: type,
      ts: Date.now(),
      userAgent: navigator.userAgent,
      extra: JSON.stringify(extraObj)
    };
    const blob = new Blob([JSON.stringify(payload)], { type: 'application/json' });
    const url = '<c:url value="/exam/log" />';

    if (navigator.sendBeacon) {
      navigator.sendBeacon(url, blob);
    } else {
      fetch(url, { method:'POST', headers:{'Content-Type':'application/json'}, body: blob, keepalive:true }).catch(()=>{});
    }
  }

  // deterrents
  document.addEventListener('contextmenu', e => e.preventDefault());
  ['copy','cut','paste'].forEach(evt => document.addEventListener(evt, e => e.preventDefault()));
  document.addEventListener('keydown', e => {
    const isMac = navigator.platform.toUpperCase().includes('MAC');
    const mod = isMac ? e.metaKey : e.ctrlKey;
    const bad = ['c','v','x','s','p','u','t','n'];
    if ((mod && bad.includes(e.key.toLowerCase())) || e.code === 'F12' || (mod && e.shiftKey && ['i','j'].includes(e.key.toLowerCase()))) {
      e.preventDefault(); e.stopPropagation();
      logEvent('blocked_shortcut', { key:e.key, code:e.code });
    }
  });

  // telemetry
  document.addEventListener('visibilitychange', () => logEvent(document.hidden ? 'tab_hidden' : 'tab_visible'));
  addEventListener('blur',  () => logEvent('window_blur'));
  addEventListener('focus', () => logEvent('window_focus'));
  addEventListener('beforeunload', () => logEvent('page_unload'));

  // optional fullscreen + detect exit
  async function enterFullscreen(){ try{ await document.documentElement.requestFullscreen(); }catch(e){} }
  document.addEventListener('fullscreenchange', () => { if (!document.fullscreenElement) logEvent('fullscreen_exit'); });

  // mark start
  logEvent('exam_start');
})();
</script>

<!-- Webcam streamer + termination flow + keepalive -->
<script>
(function () {
  var statusEl = document.getElementById('proctorMsg');
  var video = document.getElementById('cam');
  var canvas = document.getElementById('frame');
  var ctx = canvas.getContext('2d');
  var form = document.getElementById('examForm');
  var submitBtn = document.getElementById('submitBtn');
  var running = true;

  function setupCamera() {
    return navigator.mediaDevices.getUserMedia({ video: { width: 320, height: 240 }, audio: false })
      .then(function (stream) { video.srcObject = stream; })
      .catch(function () {
        statusEl.textContent = "Camera permission denied. Exam disabled.";
        if (submitBtn) submitBtn.disabled = true;
        throw new Error("camera denied");
      });
  }

  function sendFrame() {
    ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
    return new Promise(function (res) { canvas.toBlob(res, 'image/jpeg', 0.8); })
      .then(function (blob) {
        return fetch(PROCTOR_URL + "/stream_frame", {
          method: 'POST',
          headers: { 'X-Session-Id': SESSION_ID, 'Content-Type': 'application/octet-stream' },
          body: blob
        });
      })
      .then(function (resp) {
        if (!resp.ok) { throw new Error("proctor error"); }
        return resp.json();
      });
  }

  function joinReasons(payload) {
    var r = (payload && payload.reasons) ? payload.reasons : [];
    if (!Array.isArray(r)) r = [];
    return r.join(", ");
  }

  function stopCamera() {
    try {
      var s = video && video.srcObject;
      if (s && s.getTracks) s.getTracks().forEach(function(t){ t.stop(); });
    } catch (e) {}
  }

  // Terminate: mark flags ? call /api/proctor/flag ? stop cam ? submit ? lock UI
  function terminate(payload) {
    running = false;

    // 1) mark hidden inputs
    document.getElementById('terminatedFlag').value = 'true';
    document.getElementById('cheatReason').value  =
      (payload && Array.isArray(payload.reasons)) ? payload.reasons.join(', ') : 'unknown';
    document.getElementById('terminatedAt').value = new Date().toISOString();

    // 2) user feedback
    statusEl.innerHTML = '<span class="danger">Cheating detected:</span> ' + joinReasons(payload);

    // 3) persist cheat flag (server-side) before submit
    fetch('<c:url value="/api/proctor/flag"/>', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        studentId: Number(STUDENT_ID),
        testId: Number(TEST_ID),
        cheated: true,
        reasons: (payload && payload.reasons) ? payload.reasons : [],
        terminatedAt: new Date().toISOString()
      })
    })
    .catch(function () { /* even if it fails, form carries flags */ })
    .finally(function () {
      // 4) stop webcam
      stopCamera();
      // 5) submit answers + termination flags
      form.submit();
      // 6) lock UI shortly after
      setTimeout(function(){
        Array.prototype.forEach.call(document.querySelectorAll('input, button, select, textarea'),
          function(el){ el.disabled = true; });
      }, 50);
    });
  }

  function loop() {
    if (!running) return;
    sendFrame()
      .then(function (data) {
        if (data && data.terminate) {
          terminate(data);
          return;
        }
        var t = (data && data.totals_last_3min) ? data.totals_last_3min : {};
        var face = (data && typeof data.face_count_now === 'number') ? data.face_count_now : 0;
        var msg = "Face:" + face +
                  " | L:" + (t.left_s || 0) + "s" +
                  " R:" + (t.right_s || 0) + "s" +
                  " U:" + (t.up_s || 0) + "s" +
                  " D:" + (t.down_s || 0) + "s";
        statusEl.textContent = msg;
      })
      .catch(function () { statusEl.textContent = "Proctor connection issue. Retrying�"; })
      .finally(function () { if (running) { setTimeout(loop, 2000); } });
  }

  // Keep session alive (optional)
  function keepAlive(){
    fetch('${pageContext.request.contextPath}/exam/ping', {credentials:'same-origin', cache:'no-store'}).catch(function(){});
  }
  setInterval(keepAlive, 60000);
  keepAlive();

  setupCamera().then(loop);
})();
</script>
</body>
</html>
