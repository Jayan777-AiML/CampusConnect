# CampusConnect

CampusConnect is a student registration and management web application built with **Spring Boot, Spring MVC, JSP, Spring Data JPA, and MySQL**. It provides a simple interface for creating student accounts and managing student records.

## Features

- Student registration with name, email, phone, department, course, graduation year, skills, and password.
- Password hashing with BCrypt.
- Login using the registered email address and password.
- Session-based access to the student management pages.
- Student dashboard with total student count.
- Search students by name or email (case-insensitive partial match).
- Edit existing student information.
- Delete student records with a confirmation prompt.
- Logout to end the current session.

> **Note:** Accounts created before password-based login was added do not have a usable password hash. Register a new account to test login. Existing student records are not automatically deleted.

## Technology Stack

| Component | Technology |
|---|---|
| Language | Java (project configured for Java 17) |
| Backend | Spring Boot 4.2.0, Spring MVC |
| View layer | JSP and JSTL |
| Persistence | Spring Data JPA and Hibernate |
| Database | MySQL |
| Password hashing | BCrypt (`spring-security-crypto`) |
| Web server | Embedded Apache Tomcat |
| Build | Maven Wrapper |

## Requirements

- JDK 17 or later
- MySQL Server
- IntelliJ IDEA (recommended) or another Java IDE
- Internet access the first time Maven downloads project dependencies

## Project Structure

```text
CampusConnect/
├── .mvn/
├── src/
│   ├── main/
│   │   ├── java/com/campusconnect/
│   │   │   ├── controller/
│   │   │   │   └── StudentController.java
│   │   │   ├── model/
│   │   │   │   └── Student.java
│   │   │   ├── repository/
│   │   │   │   └── StudentRepository.java
│   │   │   ├── CampusConnectApplication.java
│   │   │   └── ServletInitializer.java
│   │   ├── resources/
│   │   │   └── application.properties
│   │   └── webapp/WEB-INF/views/
│   │       ├── home.jsp
│   │       ├── login.jsp
│   │       ├── register.jsp
│   │       ├── students.jsp
│   │       └── edit-student.jsp
│   └── test/
├── mvnw
├── mvnw.cmd
└── pom.xml
```

**Important:** Open the project folder that directly contains `pom.xml`, `mvnw.cmd`, `.mvn`, and `src`. Do not open only its parent folder.

## Database Setup

1. Start your local MySQL server.
2. Open MySQL Workbench or a MySQL client.
3. Create the application database:

```sql
CREATE DATABASE campusconnect_db;
```

The application uses `spring.jpa.hibernate.ddl-auto=update`, so Hibernate creates or updates the `students` table when the application starts. You do not need to create that table manually.

## Configure Database Credentials

The project does not store a database password in `application.properties`. It reads credentials from environment variables.

On Windows, open PowerShell and set your local MySQL password (replace the placeholder with your own password):

```powershell
setx DB_PASSWORD "YOUR_MYSQL_PASSWORD"
```

If your MySQL username is not `root`, set that too:

```powershell
setx DB_USERNAME "YOUR_MYSQL_USERNAME"
```

The defaults are:

- `DB_URL`: `jdbc:mysql://localhost:3306/campusconnect_db`
- `DB_USERNAME`: `root`
- `DB_PASSWORD`: must be set

`setx` applies to newly opened processes. **Close and reopen IntelliJ** after setting the variables so IntelliJ inherits them. Do not commit passwords or other secrets to GitHub.

## Build and Run

This project uses JSP files under `src/main/webapp` and is packaged as a WAR. For this setup, the reliable way to run it is to launch the **packaged WAR**, rather than running only the main class from IntelliJ's `target/classes` classpath. A direct IntelliJ main-class run may start Tomcat but fail to locate the JSP pages.

1. Open a terminal in the project root (the folder containing `pom.xml`).
2. Build the application:

```powershell
.\mvnw.cmd clean package
```

3. When Maven reports `BUILD SUCCESS`, run the WAR:

```powershell
java -jar target\CampusConnect-0.0.1-SNAPSHOT.war
```

4. Wait for the console message:

```text
Tomcat started on port 8080
Started CampusConnectApplication
```

5. Open the application in your browser: <http://localhost:8080>

To stop the application, press `Ctrl+C` in the terminal.

### If port 8080 is already in use

Stop the older CampusConnect process before starting another instance. On Windows, identify the process using:

```powershell
netstat -ano | findstr :8080
```

Only terminate the listed PID if you have confirmed it belongs to the old CampusConnect process.

## Application Pages

| Page | URL | Access |
|---|---|---|
| Home | `http://localhost:8080/` | Public |
| Register | `http://localhost:8080/register` | Public |
| Login | `http://localhost:8080/login` | Public |
| Student dashboard | `http://localhost:8080/students` | Requires login |
| Logout | `http://localhost:8080/logout` | Ends the current session |

## How to Use

1. Open the home page and select **Register**.
2. Create an account with a name, email, password, and student details.
3. Log in using the same email address and password.
4. Use the dashboard to view and search student records.
5. Use **Edit** to update a record or **Delete** to remove it.
6. Select **Logout** when finished.

## Running Tests

The application context test uses an in-memory H2 database configured in `src/test/resources/application-test.properties`. This keeps the context-load test separate from the local MySQL database.

Run tests and build the WAR with:

```powershell
.\mvnw.cmd clean package
```

## Current Scope and Notes

- This is a student project and a basic session-based login flow; it is not a production identity-management system.
- The application has no separate admin roles or role-based permissions.
- Student management pages require a logged-in session, but the current project does not implement per-student ownership rules.
- Passwords for new registrations are stored as BCrypt hashes. Never store or publish plain-text passwords.
- The database is local by default; deployment to a hosted database or cloud service requires separate configuration.
