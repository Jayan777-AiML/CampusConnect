<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register | CampusConnect</title>

    <style>
        * {
            box-sizing: border-box;
        }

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
            width: 420px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        h2 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin: 14px 0 6px;
            color: #334155;
        }

        input {
            width: 100%;
            padding: 11px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 22px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background: #1d4ed8;
        }

        .links {
            text-align: center;
            margin-top: 20px;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="register-box">

    <h2>CampusConnect</h2>
    <p class="subtitle">Create your student account</p>
    <% if (request.getAttribute("successMessage") != null) { %>
    <p style="color: green;">
        <%= request.getAttribute("successMessage") %>
    </p>
    <% } %>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <p style="color: red;">
        <%= request.getAttribute("errorMessage") %>
    </p>
    <% } %>

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <label>Full Name</label>
        <input type="text" name="name"
               placeholder="Enter your full name" required>

        <label>Email Address</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password"
               name="password"
               placeholder="Create a password"
               minlength="6"
               required>

        <label>Phone Number</label>
        <input type="tel" name="phone"
               placeholder="Enter your phone number">

        <label>Department</label>
        <input type="text" name="department"
               placeholder="Enter your department">

        <label>Course</label>
        <input type="text" name="course"
               placeholder="Enter your course">

        <label>Graduation Year</label>
        <input type="number" name="graduationYear"
               placeholder="e.g. 2028">

        <label>Skills</label>
        <input type="text" name="skills"
               placeholder="e.g. Java, Python, SQL">

        <button type="submit">Create Account</button>

    </form>

    <div class="links">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">
            Login
        </a>
        <br><br>
        <a href="${pageContext.request.contextPath}/">
            Back to Home
        </a>
    </div>

</div>

</body>
</html>