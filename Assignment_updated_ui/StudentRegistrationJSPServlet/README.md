# Student Registration (JSP and Servlets)

## Requirements
- JDK 21
- Maven 3.10+
- Apache Tomcat 10.1+

## Run
Open this folder in VS Code terminal and run:
```powershell
mvn clean package
```
Copy `target\StudentRegistration.war` into Tomcat's `webapps` folder, start Tomcat, then open:
`http://localhost:8080/StudentRegistration/`

The application stores registrations in application memory. Data resets when Tomcat restarts. This is a learning project and does not use a database.
