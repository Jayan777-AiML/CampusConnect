<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register | CampusConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .register-box {
            background: white;
            width: 440px;
            max-width: 100%;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }
        h2 { text-align: center; color: #1e293b; margin-bottom: 8px; }
        .subtitle { text-align: center; color: #64748b; margin-bottom: 25px; }
        label { display: block; margin: 14px 0 6px; color: #334155; }
        input {
            width: 100%; padding: 11px;
            border: 1px solid #cbd5e1; border-radius: 6px; font-size: 14px;
        }
        button {
            width: 100%; padding: 12px; margin-top: 22px;
            background: #2563eb; color: white; border: none;
            border-radius: 6px; cursor: pointer; font-size: 16px;
        }
        button:hover { background: #1d4ed8; }
        .links { text-align: center; margin-top: 20px; line-height: 1.8; }
        a { color: #2563eb; text-decoration: none; }
        .message { padding: 11px; border-radius: 6px; margin: 14px 0; }
        .success { background: #dcfce7; color: #166534; }
        .error { background: #fee2e2; color: #991b1b; }
    </style>
</head>
<body>
<div class="register-box">
    <h2>CampusConnect</h2>
    <p class="subtitle">Create your student account</p>

    <c:if test="${not empty successMessage}">
        <div class="message success"><c:out value="${successMessage}"/></div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="message error"><c:out value="${errorMessage}"/></div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <label for="name">Full Name</label>
        <input id="name" type="text" name="name" placeholder="Enter your full name" required>

        <label for="email">Email Address</label>
        <input id="email" type="email" name="email" placeholder="Enter your email" autocomplete="username" required>

        <label for="password">Password</label>
        <input id="password" type="password" name="password"
               placeholder="Create a password" minlength="6"
               autocomplete="new-password" required>

        <label for="phone">Phone Number</label>
        <input id="phone" type="tel" name="phone" placeholder="Enter your phone number">

        <label for="department">Department</label>
        <input id="department" type="text" name="department" placeholder="Enter your department">

        <label for="course">Course</label>
        <input id="course" type="text" name="course" placeholder="Enter your course">

        <label for="graduationYear">Graduation Year</label>
        <input id="graduationYear" type="number" name="graduationYear" placeholder="e.g. 2028">

        <label for="skills">Skills</label>
        <input id="skills" type="text" name="skills" placeholder="e.g. Java, Python, SQL">

        <button type="submit">Create Account</button>
    </form>

    <div class="links">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">Login</a>
        <br>
        <a href="${pageContext.request.contextPath}/">Back to Home</a>
    </div>
</div>
</body>
</html>
