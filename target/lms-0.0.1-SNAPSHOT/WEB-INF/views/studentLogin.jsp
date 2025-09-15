<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login to EyeOnU</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>
    <div class="login-container">
        <!-- Show success or error messages -->
        <c:if test="${not empty msg}">
            <div style="color:green">${msg}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div style="color:red">${error}</div>
        </c:if>

        <form action="<c:url value='/login'/>" method="post" class="login-form">
            <h2 class="login-title">Login to EyeOnU</h2>
            <p class="login-subtitle">Welcome back! Please login to continue.</p>

            <label for="username">Email</label>
            <input 
                type="email" 
                id="username" 
                name="email" 
                placeholder="Enter your email" 
                required 
                autocomplete="username"
            />

            <label for="password">Password</label>
            <input 
                type="password" 
                id="password" 
                name="password" 
                placeholder="Enter your password" 
                required 
                autocomplete="current-password"
            />

            <label for="role">Select Role</label>
            <select id="role" name="role" required style="color: #607A90;" onchange="this.style.color='white';">
                <option value="" disabled selected>-- Choose Role --</option>
                <option value="admin">Admin</option>
                <option value="teacher">Teacher</option>
                <option value="student">Student</option>
            </select>
	 		
            <div class="options">
                <label class="remember-me">
                    <input type="checkbox" name="remember" />
                    Remember me
                </label>
                <a href="#" class="forgot">Forgot Password?</a>
            </div>

            <button type="submit" class="btn-submit">Log In</button>
            <p style="text-align:center; margin-top:15px;">
            <a href="<c:url value='/'/>">Home</a>
        </p>
        </form>

        
    </div>
</body>
</html>
