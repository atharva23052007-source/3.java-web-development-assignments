# Student Marks Management (MVC Architecture)

## MVC structure
- Model: `model/StudentMarks.java` stores student details and calculates total, percentage and result.
- View: JSP pages under `src/main/webapp` display the form and result.
- Controller: `controller/MarksController.java` receives form data, validates it, creates the model and forwards to the result view.

## Requirements
JDK 21, Maven 3.10+, Apache Tomcat 10.1+.

## Run
From this folder:
```powershell
mvn clean package
```
Copy `target\StudentMarksMVC.war` into Tomcat's `webapps` folder, start Tomcat and open:
`http://localhost:8080/StudentMarksMVC/`

Enter marks between 0 and 100 for each subject. Pass requires at least 35 in every subject. Data is calculated for the submitted request and is not permanently stored; this learning project does not use a database.
