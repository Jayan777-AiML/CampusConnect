<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | CampusConnect</title>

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
            max-width: 1200px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
        }

        h1 {
            margin-bottom: 8px;
        }

        .subtitle {
            color: #64748b;
        }

        .summary {
            background: #eff6ff;
            padding: 18px;
            border-radius: 8px;
            margin: 25px 0;
        }

        .summary h2 {
            margin: 0;
            color: #2563eb;
        }

        .search-form {
            display: flex;
            gap: 10px;
            margin: 20px 0;
            align-items: center;
        }

        .search-form input {
            flex: 1;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 15px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 12px 22px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #1d4ed8;
        }

        .reset-button {
            background: #64748b;
            color: white;
            padding: 12px 18px;
            border-radius: 6px;
            text-decoration: none;
        }

        .reset-button:hover {
            background: #475569;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            min-width: 950px;
        }

        th, td {
            padding: 13px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }

        th {
            background: #2563eb;
            color: white;
        }

        tr:hover {
            background: #f8fafc;
        }

        .empty {
            text-align: center;
            padding: 25px;
            color: #64748b;
        }

        .button {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 10px 16px;
            border-radius: 6px;
            text-decoration: none;
            margin-top: 20px;
        }

        .button:hover {
            background: #1d4ed8;
        }

        .edit-button {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 7px 12px;
            border-radius: 5px;
            text-decoration: none;
        }

        .edit-button:hover {
            background: #1d4ed8;
        }

        .message {
            padding: 12px;
            margin: 15px 0;
            border-radius: 6px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
        }

        @media (max-width: 600px) {
            body {
                padding: 12px;
            }

            .container {
                padding: 15px;
            }

            .search-form {
                flex-wrap: wrap;
            }

            .search-form input {
                flex-basis: 100%;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>CampusConnect</h1>
    <p class="subtitle">Student Management Dashboard</p>

    <!-- Success and Error Messages -->
    <c:if test="${not empty successMessage}">
        <div class="message success">
            <c:out value="${successMessage}"/>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="message error">
            <c:out value="${errorMessage}"/>
        </div>
    </c:if>

    <!-- Total Student Count -->
    <div class="summary">
        <h2>${totalStudents}</h2>
        <p>Total Registered Students</p>
    </div>

    <h2>Registered Students</h2>

    <!-- Search Form -->
    <form action="${pageContext.request.contextPath}/students"
          method="get"
          class="search-form">

        <label for="studentSearch">Search students:</label>

        <input
                id="studentSearch"
                type="text"
                name="q"
                value="<c:out value='${q}'/>"
                placeholder="Search by name or email...">

        <button type="submit">Search</button>

        <a href="${pageContext.request.contextPath}/students"
           class="reset-button">
            Reset
        </a>

    </form>

    <!-- Student Table -->
    <div class="table-wrapper">

        <table>

            <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Department</th>
                <th>Course</th>
                <th>Graduation Year</th>
                <th>Skills</th>
                <th>Actions</th>
            </tr>
            </thead>

            <tbody>

            <c:forEach var="student" items="${students}">
                <tr>
                    <td>${student.id}</td>
                    <td><c:out value="${student.name}"/></td>
                    <td><c:out value="${student.email}"/></td>
                    <td><c:out value="${student.phone}"/></td>
                    <td><c:out value="${student.department}"/></td>
                    <td><c:out value="${student.course}"/></td>
                    <td>${student.graduationYear}</td>
                    <td><c:out value="${student.skills}"/></td>

                    <!-- Edit and Delete Buttons -->
                    <td>
                        <a href="${pageContext.request.contextPath}/students/edit/${student.id}"
                           style="background:#2563eb; color:white; padding:7px 12px;
                                  border-radius:5px; text-decoration:none;">
                            Edit
                        </a>

                        <form action="${pageContext.request.contextPath}/students/delete/${student.id}"
                              method="post"
                              style="display:inline;"
                              onsubmit="return confirm('Are you sure you want to delete this student?');">

                            <button type="submit"
                                    style="background:#dc2626; padding:7px 12px;">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty students}">
                <tr>
                    <td colspan="9" class="empty">
                        No students found.
                    </td>
                </tr>
            </c:if>

            </tbody>

        </table>

    </div>

    <!-- Navigation -->
    <a href="${pageContext.request.contextPath}/register"
       class="button">
        Add New Student
    </a>

    <a href="${pageContext.request.contextPath}/"
       class="button">
        Back to Home
    </a>

    <a href="${pageContext.request.contextPath}/logout"
       class="button" style="background:#64748b;">
        Logout
    </a>

</div>

</body>
</html>