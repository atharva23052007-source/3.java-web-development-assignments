# JSP Assignments – 8 Practical Programs

A single Maven WAR project containing eight separate JSP practicals. Built for JDK 21 and Apache Tomcat 10.1 (Jakarta EE 10).

## Requirements
- JDK 21
- Maven 3.9+
- Apache Tomcat 10.1+

## Build
Open a terminal in the `JSPAssignments` folder and run:

```powershell
mvn clean package
```

The WAR will be created at `target/JSPAssignments.war`.

## Deploy on Tomcat
Copy the WAR into Tomcat's `webapps` folder, then start Tomcat:

```powershell
Copy-Item ".\target\JSPAssignments.war" "$env:CATALINA_HOME\webapps\JSPAssignments.war" -Force
& "$env:CATALINA_HOME\bin\startup.bat"
```

Open `http://localhost:8080/JSPAssignments/`.

## Practical links
1. Student information: `student-info.jsp`
2. Square and cube: `square-cube.jsp`
3. JSP lifecycle: `lifecycle.jsp` (watch Tomcat console/logs)
4. Session implicit object: `session-student.jsp`
5. Login and personalized welcome: `login.jsp` (demo credentials: `student` / `1234`)
6. JSTL conditional result: `student-result.jsp`
7. JSTL forEach student list: `student-list.jsp`
8. Custom college tag: `college-info.jsp`

## Notes
- JSTL 3.0 dependencies are included in Maven.
- The custom tag is implemented using `SimpleTagSupport` and declared in `WEB-INF/tlds/college.tld`.
- The login is a classroom demonstration, not production authentication.
- The JSP lifecycle page prints messages from `jspInit()` and `jspDestroy()` in the Tomcat console. JSP service execution is demonstrated by the generated JSP request handling; it is not overridden.
