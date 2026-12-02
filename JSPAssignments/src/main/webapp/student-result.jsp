<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>JSTL Student Result</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 06</p><h1>Student Result Using JSTL</h1>
<c:set var="studentName" value="Aarav Sharma"/>
<c:set var="marks" value="78"/>
<p>Student: <b><c:out value="${studentName}"/></b></p><p>Marks: <b><c:out value="${marks}"/> / 100</b></p>
<c:choose>
 <c:when test="${marks ge 75}"><div class="notice"><b>Distinction</b> – Excellent performance!</div></c:when>
 <c:when test="${marks ge 40}"><div class="notice"><b>Pass</b> – Good effort.</div></c:when>
 <c:otherwise><div class="notice"><b>Fail</b> – Needs improvement.</div></c:otherwise>
</c:choose>
<p class="muted">This page demonstrates c:set, c:out, c:choose, c:when and c:otherwise.</p>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
