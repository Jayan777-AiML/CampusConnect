CAMPUSCONNECT - QUICK START
===========================

PROJECT FOLDER
--------------
Open the folder that directly contains:
  pom.xml
  mvnw.cmd
  .mvn
  src

This ZIP has one CampusConnect project root. Do not open a parent folder that
only contains the CampusConnect project folder.

ONE-TIME MYSQL PASSWORD SETUP (WINDOWS)
--------------------------------------
The MySQL password is intentionally not stored in this project file.
Set your own local MySQL password as a Windows user environment variable.

1. Open PowerShell.
2. Run this command, replacing the text with the password for your local MySQL user:

   setx DB_PASSWORD "YOUR_MYSQL_PASSWORD"

3. Close IntelliJ completely and reopen it so it receives the new environment variable.
4. Ensure the MySQL server is running and the database campusconnect_db exists.

If your MySQL username is not root, also set DB_USERNAME:
   setx DB_USERNAME "YOUR_MYSQL_USERNAME"

RUN FROM INTELLIJ
-----------------
1. Open the CampusConnect folder (the folder containing pom.xml).
2. Wait for Maven import to finish.
3. Open src/main/java/com/campusconnect/CampusConnectApplication.java.
4. Click the green Run button beside the main method.
5. Wait for "Tomcat started on port 8080".
6. Open http://localhost:8080

PAGES
-----
Home:       http://localhost:8080/
Register:   http://localhost:8080/register
Login:      http://localhost:8080/login
Dashboard:  http://localhost:8080/students (requires login)

MAVEN BUILD (OPTIONAL)
----------------------
From the same folder as pom.xml:
   .\mvnw.cmd clean package

The project uses an in-memory H2 database only for the context-load test, so
building the project does not require a running MySQL server. The application
itself uses your local MySQL database.

LOGIN NOTE
----------
New registrations save passwords as BCrypt hashes. Student records that were
created before password support was added do not have a usable password. Use a
new registration with an email address not already present in the students
table to test login.

The project keeps the existing student-management features: registration,
login, student listing, search, edit and delete. No additional feature modules
have been added.
