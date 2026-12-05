<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>CampusConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: #1e293b;
        }
        .home-box {
            width: 600px;
            max-width: 100%;
            background: white;
            padding: 45px 35px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
        }
        h1 { margin-top: 0; }
        p { color: #64748b; margin-bottom: 28px; }
        a {
            display: inline-block;
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 12px 22px;
            margin: 5px;
            border-radius: 6px;
        }
        a.secondary { background: #64748b; }
    </style>
</head>
<body>
<div class="home-box">
    <h1>Welcome to CampusConnect!</h1>
    <p>Your student management portal</p>
    <a href="${pageContext.request.contextPath}/login">Login</a>
    <a class="secondary" href="${pageContext.request.contextPath}/register">Register</a>
</div>
</body>
</html>
