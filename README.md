BloodSync
Blood Donation Management System

BloodSync is a Java-based web application intended to support
blood-donation-related activities through a web interface. This
repository contains the application source code and database resources.
Note: This README is based on the project details currently
available. Exact modules, user roles, and workflows should be verified
against the latest source code before publishing.

Technology Stack
  Layer                Technology
  Backend              Java
Web layer            JSP and Servlets
Database             MySQL
Application server   Apache Tomcat
Frontend             HTML, CSS, JavaScript (verify against the current source)
Project Structure
The application uses a Java web-application structure. The exact package
and directory names may vary in the current project.
BloodSync/
├── src/                 # Java source files (if present)
├── WebContent/          # JSP, CSS, JavaScript and web resources (if present)
├── WEB-INF/             # Web application configuration and libraries
├── database/            # SQL scripts (if included)
└── README.md
Prerequisites
Install the following software before running the project:
- Java Development Kit (JDK)
- Apache Tomcat (the project has previously been run with Tomcat 10.1)
- MySQL Server
- An IDE such as Eclipse, Spring Tool Suite, or IntelliJ IDEA with
  web-project support
Check the project configuration and library compatibility before
choosing a Tomcat version. In particular, applications written for
javax.servlet may need migration or a compatible Tomcat version when
run on Tomcat 10+, which uses jakarta.servlet.
Database Setup
1. Start the MySQL server.
2. Open MySQL Workbench or another MySQL client.
3. Create a database for BloodSync.
4. Import the SQL backup/script supplied with the project.
5. Update the database connection settings in the application's
   configuration or Java database-connection class.
Example:
CREATE DATABASE bloodsync;
The database name, table names, credentials, and connection settings
must match the SQL file and application configuration. Do not use the
example credentials below in a real deployment.

Run Locally
1. Clone or download this repository.
2. Import the project into your Java IDE as a web application.
3. Configure the JDK and Apache Tomcat runtime.
4. Set up MySQL and import the project's SQL script.
5. Update the database connection configuration.
6. Add the project to the Tomcat server.
7. Start Tomcat and open the application in your browser.
The local URL commonly follows this pattern:
http://localhost:8080/BloodSync/
Use the actual context path configured in Tomcat if it differs.
Configuration
Before running the application, verify:
- MySQL host, port, database name, username, and password.
- JDBC driver availability.
- Tomcat runtime and Servlet API compatibility.
- Any project-specific file paths or environment settings.
Do not commit database passwords, API keys, or other secrets to GitHub.
Screenshots
Add screenshots of the actual running application here. Suggested
screenshots:
- Home page
- Main application dashboard
- Blood-donation-related forms or pages
- Any administrative or user workflow that exists in the
  implementation
Only include screenshots of features that are implemented in the
project.
Testing
Test the application locally after configuring the database and server.
Record only test cases that have actually been executed and verified.
  Test area                           Verification
  Application startup                 Confirm the application opens on
the configured Tomcat server

  Database connection                 Confirm the application can connect
to MySQL

  Page navigation                     Verify the implemented pages and
links
Forms and workflows                 Test each implemented workflow with
valid and invalid inputs
Known Compatibility Consideration
If the project uses older javax.servlet imports, Tomcat 10 or newer
may require code and dependency updates to the jakarta.servlet
namespace. Confirm the imports and deployment configuration before
changing the server version.
Future Enhancements
Potential improvements can be documented here after reviewing the
current implementation. Add only enhancements that are relevant to the
project's scope.
Contributors
Add the project contributors and their roles here.
License
No license has been specified. All rights remain with the project owner
unless a license is added to this repository.
