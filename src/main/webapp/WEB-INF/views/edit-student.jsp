<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student | CampusConnect</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            margin: 0;
            padding: 30px;
            color: #1e293b;
        }

        .container {
            max-width: 600px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
        }

        h1 {
            text-align: center;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 16px;
            margin-bottom: 7px;
            color: #334155;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 15px;
        }

        button, .back {
            display: inline-block;
            margin-top: 22px;
            padding: 12px 20px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #1d4ed8;
        }

        .back {
            background: #64748b;
            margin-left: 8px;
        }

        .back:hover {
            background: #475569;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Edit Student</h1>
    <p class="subtitle">Update Student Information</p>

    <c:if test="${not empty errorMessage}">
        <div style="background:#fee2e2;color:#991b1b;padding:11px;border-radius:6px;margin:14px 0;">
            <c:out value="${errorMessage}"/>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/students/update"
          method="post">

        <input type="hidden" name="id" value="${student.id}">

        <label>Full Name</label>
        <input type="text" name="name"
               value="<c:out value='${student.name}'/>" required>

        <label>Email Address</label>
        <input type="email" name="email"
               value="<c:out value='${student.email}'/>" required>

        <label>Phone Number</label>
        <input type="tel" name="phone"
               value="<c:out value='${student.phone}'/>">

        <label>Department</label>
        <input type="text" name="department"
               value="<c:out value='${student.department}'/>">

        <label>Course</label>
        <input type="text" name="course"
               value="<c:out value='${student.course}'/>">

        <label>Graduation Year</label>
        <input type="number" name="graduationYear"
               value="<c:out value='${student.graduationYear}'/>">

        <label>Skills</label>
        <input type="text" name="skills"
               value="<c:out value='${student.skills}'/>">

        <button type="submit">Update Student</button>

        <a href="${pageContext.request.contextPath}/students"
           class="back">Cancel</a>

    </form>

</div>

</body>
</html>