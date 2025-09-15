<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Register - EyeOnU</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css" />
    <style>
        .register-container { justify-content:center; align-items:center; min-height:70vh; }
        .form-box { display:flex; gap:30px; padding:0 30px; border-radius:10px; align-items:center; }
        .photo-upload {
            width:200px; height:200px; border:2px dashed #aaa; border-radius:10px;
            display:flex; justify-content:center; align-items:center; cursor:pointer;
            overflow:hidden; position:relative; background:transparent;
        }
        .photo-upload input[type="file"] { display:none; }
        .photo-upload img { width:100%; height:100%; object-fit:cover; }
        .form-fields { flex:1; display:flex; flex-direction:column; }
        .form-fields label { margin-top:10px; }
        .form-fields input, .form-fields select, .form-fields button { padding:8px; margin-top:5px; border-radius:6px; border:1px solid #ccc; }
        .form-fields button { margin-top:20px; background:#007bff; color:white; border:none; cursor:pointer; }
        .form-fields button:hover { background:#0056b3; }
        .form-title { text-align:center; width:100%; margin-bottom:20px; }
        body { align-items:center; }
    </style>
</head>
<body>

<div class="register-container">
    <h2 class="form-title">Register to EyeOnU</h2>
    
    <c:if test="${not empty error}">
        <div style="color: red; text-align:center;">${error}</div>
    </c:if>

    <form:form method="post" modelAttribute="registerForm"
               action="${pageContext.request.contextPath}/register/${role}"
               enctype="multipart/form-data">

        <div class="form-box">

            <!-- Photo upload block -->
            <div class="photo-upload" onclick="document.getElementById('photo').click()">
                <span class="plus" 
                      style="all: unset; color: gray; font-size: 2em; pointer-events: none; 
                             position: absolute; z-index:0.5; user-select:none;">
                    +
                </span>
                
                <input type="file" id="photo" name="photo" accept="image/*" onchange="previewPhoto(event)" />

                <!-- Display preview if available -->
                <c:if test="${not empty registerForm.photoTemp}">
                    <img id="previewImg" src="${registerForm.photoTemp}" alt="Preview" />
                    <script>
                        document.addEventListener("DOMContentLoaded", () => {
                            const plusSign = document.querySelector(".photo-upload .plus");
                            plusSign.style.display = "none";
                        });
                    </script>
                </c:if>
            </div>

            <form:hidden path="photoPath"/>
            <form:hidden path="photoTemp"/>
            <form:hidden path="role"/>

            <!-- Form fields -->
            <div class="form-fields">
                <label for="name">Full Name</label>
                <form:input path="name" id="name" placeholder="John Doe" required="true" />

                <label for="email">Email Address</label>
                <form:input path="email" id="email" type="email" placeholder="your-email@uit.edu.mm" required="true" />

                <c:choose>
                    <c:when test="${role eq 'student'}">
                        <label for="classId">Select Class</label>
                        <form:select path="classId" id="classId" required="true">
                            <form:option value="" label="--Select Class--"/>
                            <c:forEach var="c" items="${classes}">
                                <form:option value="${c.classId}" label="${c.year} - ${c.sectionOrMajor}"/>
                            </c:forEach>
                        </form:select>
                    </c:when>
                    <c:when test="${role eq 'teacher' and not empty faculties}">
                        <label for="facultyId">Select Faculty</label>
                        <form:select path="facultyId" id="facultyId" required="true">
                            <form:option value="" label="--Select Faculty--"/>
                            <c:forEach var="f" items="${faculties}">
                                <form:option value="${f.facultyId}" label="${f.name}"/>
                            </c:forEach>
                        </form:select>
                    </c:when>
                </c:choose>

                <label for="password">Password</label>
                <div style="position:relative;">
                    <form:password path="password" id="password" placeholder="Create a strong password" maxlength="30" required="true"/>
                    <img id="togglePassword" src="${pageContext.request.contextPath}/images/eye-open.png"
                         style="position:absolute; right:10%; top:18%; width:24px; height:24px; cursor:pointer;" />
                </div>

                <label for="confirmPassword">Confirm Password</label>
                <div style="position:relative;">
                    <input type="password" id="confirmPassword" placeholder="Re-enter your password" required/>
                    <img id="toggleConfirmPassword" src="${pageContext.request.contextPath}/images/eye-open.png"
                         style="position:absolute; right:10%; top:18%; width:24px; height:24px; cursor:pointer;" />
                </div>

                <div id="passwordError" style="color:red; font-size:0.9em; margin-top:4px;"></div>
                <div id="confirmError" style="color:red; font-size:0.9em; margin-top:4px;"></div>
            </div>
        </div>

        <div style="text-align: center; margin: 10px;">
            <button type="submit">Register</button>
        </div>

        <p style="text-align:center; margin:0px 15px;">
            <a href="${pageContext.request.contextPath}/login">Already have an account? Login here</a>
        </p>
        <p style="text-align:center; margin:0px;">
            <a href="<c:url value='/'/>">Home</a>
        </p>
    </form:form>
</div>

<script>
const password = document.getElementById("password");
const confirmPassword = document.getElementById("confirmPassword");
const passwordError = document.getElementById("passwordError");
const confirmError = document.getElementById("confirmError");
const togglePassword = document.getElementById("togglePassword");
const toggleConfirmPassword = document.getElementById("toggleConfirmPassword");

// Regex password checks
function validatePasswordStrength(pwd) {
    if (pwd.length < 6) return "Password must be at least 6 characters.";
    if (pwd.length > 30) return "Password must not exceed 30 characters.";
    if (!/[0-9]/.test(pwd)) return "Password must contain at least one number.";
    if (!/[!@#$%^&*(),.?\":{}|<>_\-+=]/.test(pwd)) return "Password must contain at least one symbol.";
    if (/^(.)\1{5,}$/.test(pwd)) return "Password cannot be the same character repeated.";
    if (/(0123|1234|2345|3456|4567|5678|6789|abcd|bcde|cdef|defg|efgh|fghi|ghij)/i.test(pwd)) 
        return "Password cannot contain simple sequences.";
    return "";
}

password.addEventListener("input", () => {
    passwordError.textContent = validatePasswordStrength(password.value);
});
confirmPassword.addEventListener("input", () => {
    confirmError.textContent = confirmPassword.value !== password.value ? "Passwords do not match." : "";
});

document.querySelector("form").addEventListener("submit", (e) => {
    const pwdMsg = validatePasswordStrength(password.value);
    if (pwdMsg) { e.preventDefault(); passwordError.textContent = pwdMsg; }
    else if (password.value !== confirmPassword.value) { e.preventDefault(); confirmError.textContent = "Passwords do not match."; }
});

// Toggle password visibility
function toggleEye(field, toggleIcon) {
    if (field.type === "password") { field.type = "text"; toggleIcon.src = "${pageContext.request.contextPath}/images/eye-closed.png"; }
    else { field.type = "password"; toggleIcon.src = "${pageContext.request.contextPath}/images/eye-open.png"; }
}
togglePassword.addEventListener("click", () => toggleEye(password, togglePassword));
toggleConfirmPassword.addEventListener("click", () => toggleEye(confirmPassword, toggleConfirmPassword));

// Photo preview
function previewPhoto(event) {
    const input = event.target;
    const previewBox = input.parentElement;
    const plusSign = previewBox.querySelector(".plus");
    let img = previewBox.querySelector("img");

    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = function(e) {
            if (!img) { img = document.createElement("img"); previewBox.appendChild(img); }
            img.id = "previewImg";
            img.src = e.target.result;
            plusSign.style.display = "none";
        }
        reader.readAsDataURL(input.files[0]);
    } else if (img) {
        previewBox.removeChild(img);
        plusSign.style.display = "block";
    }
}
</script>

</body>
</html>
