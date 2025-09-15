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
    --bg: #94BBE9;       /* Base background color */
    --panel: #94BBE9;    /* Topbar panel color */
    --border: #000;      /* Border color */
    --muted: #555;       /* Muted text color */
    --brand: #000;       /* Brand / primary buttons */
}

html, body {
    height: 100%;
    background: var(--bg);
    color: #000;
    margin: 0;
}

.card {
    background: #c2d9f2;      /* Light card variant */
    border: 1px solid var(--border);
}

.btn-primary {
    background: #000000;
    border-color: var(--brand);
    color: #fff;
}

.form-control {
    background: #fff;
    color: #000;
    border: 1px solid var(--border);
}

.muted {
    color: var(--muted);
}

.danger {
    color: #f87171;
    font-weight: 600;
}

/* Proctor topbar */
.proctor-topbar {
    position: fixed;
    top: 0; left: 0; right: 0;
    z-index: 4000;
    background: var(--panel);
    border-bottom: 1px solid var(--border);
    padding: 8px 0;
    box-shadow: none; /* Removed animation/shadow effect */
}

body { 
    --topbar-h: 0px; 
}

.main-wrap { 
    padding-top: var(--topbar-h); 
}

.cam-big {
    width: 320px; 
    height: 240px;
    border-radius: 12px; 
    border: 1px solid var(--border);
    object-fit: cover; 
    background: #000;
}

.proctor-status {
    font-size: 0.95rem;
}

.proctor-status .danger {
    color: #f87171;
    font-weight: 600;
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
        <div class="spinner-border spinner-border-sm" role="status"></div>
        <div>
          <strong>Proctoring active.</strong>
          <span id="proctorMsg">Keep your face centered and only you in frame.</span>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="main-wrap">
  <div class="container p-4">
    <h2 class="mb-1"><c:out value="${test.testTitle}"/></h2>
    <p class="muted mb-3">
      Student: <strong><c:out value="${student.name}"/></strong>
      &nbsp;|&nbsp; Class <strong><c:out value="${student.classId}"/></strong>
    </p>

    <!-- Essay form -->
    <c:url var="submitBase" value="/exam/essaysubmit"/>
    <form method="post"
          action="${submitBase}/${test.testId}?studentId=${student.studentId}"
          id="essayForm">

      <!-- server timing + CSRF -->
      <input type="hidden" name="startedAtServerMs" value="<c:out value='${startedAtServerMs}'/>" />
      <c:if test="${not empty _csrf}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
      </c:if>

      <!-- proctor termination flags -->
      <input type="hidden" name="terminated" id="terminatedFlag" value="false">
      <input type="hidden" name="cheat_reason" id="cheatReason" value="">
      <input type="hidden" name="terminated_at" id="terminatedAt" value="">

      <!-- Essay questions -->
      <c:forEach var="q" items="${questions}" varStatus="st">
        <div class="card mb-3">
          <div class="card-body">
            <p class="mb-2"><strong>Q<c:out value="${st.index + 1}"/>:</strong>
              <c:out value="${q.questionText}"/></p>
            <textarea name="answers[${q.id}]" class="form-control" rows="5" required></textarea>
          </div>
        </div>
      </c:forEach>

      <button class="btn btn-primary" type="submit" id="submitBtn">Submit</button>
    </form>
  </div>
</div>

<canvas id="frame" width="320" height="240" style="display:none;"></canvas>

<!-- JS config -->
<script>
  var PROCTOR_URL = '<c:out value="${proctorUrl}"/>';
  var SESSION_ID  = '<c:out value="${sessionId}"/>';
  var STUDENT_ID  = <c:out value="${student.studentId}"/>;
  var TEST_ID     = <c:out value="${test.testId}"/>;
  const EXAM_ID = TEST_ID;
  const USER_ID = STUDENT_ID;
</script>

<!-- ?? Telemetry logger + webcam + termination flow (copied from MCQ) -->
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

  document.addEventListener('visibilitychange', () => logEvent(document.hidden ? 'tab_hidden' : 'tab_visible'));
  addEventListener('blur',  () => logEvent('window_blur'));
  addEventListener('focus', () => logEvent('window_focus'));
  addEventListener('beforeunload', () => logEvent('page_unload'));
  document.addEventListener('fullscreenchange', () => { if (!document.fullscreenElement) logEvent('fullscreen_exit'); });

  logEvent('exam_start');
})();
</script>

<script>
(function () {
  var statusEl = document.getElementById('proctorMsg');
  var video = document.getElementById('cam');
  var canvas = document.getElementById('frame');
  var ctx = canvas.getContext('2d');
  var form = document.getElementById('essayForm');
  var submitBtn = document.getElementById('submitBtn');
  var running = true;

  let formSubmitted = false;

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

  function terminate(payload) {
    if (formSubmitted) return;  // Prevent duplicate submission
    formSubmitted = true;

    running = false;
    document.getElementById('terminatedFlag').value = 'true';
    document.getElementById('cheatReason').value  =
      (payload && Array.isArray(payload.reasons)) ? payload.reasons.join(', ') : 'unknown';
    document.getElementById('terminatedAt').value = new Date().toISOString();
    statusEl.innerHTML = '<span class="danger">Cheating detected:</span> ' + joinReasons(payload);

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
    }).finally(function () {
      stopCamera();
      form.submit();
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
      .catch(function () { statusEl.textContent = "Proctor connection issue. Retrying…"; })
      .finally(function () { if (running) { setTimeout(loop, 2000); } });
  }

  function keepAlive(){
    fetch('${pageContext.request.contextPath}/exam/ping', {credentials:'same-origin', cache:'no-store'}).catch(function(){}); 
  }
  setInterval(keepAlive, 60000);
  keepAlive();

  setupCamera().then(loop);
})();
</script>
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

</body>
</html>
