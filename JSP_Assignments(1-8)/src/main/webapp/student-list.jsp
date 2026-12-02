<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
List<Map<String,Object>> students=new ArrayList<>();
students.add(Map.of("roll",22,"name","Aarav Sharma","department","Computer Engineering"));
students.add(Map.of("roll",23,"name","Diya Patel","department","Information Technology"));
students.add(Map.of("roll",24,"name","Kabir Shah","department","Computer Engineering"));
students.add(Map.of("roll",25,"name","Anaya Desai","department","Electronics"));
request.setAttribute("students",students);
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>JSTL Student List</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 07</p><h1>Student List Using JSTL</h1>
<table><tr><th>Roll No.</th><th>Name</th><th>Department</th></tr>
<c:forEach var="student" items="${students}">
<tr><td><c:out value="${student.roll}"/></td><td><c:out value="${student.name}"/></td><td><c:out value="${student.department}"/></td></tr>
</c:forEach></table>
<p class="muted">The c:forEach tag iterates through the students collection.</p>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
