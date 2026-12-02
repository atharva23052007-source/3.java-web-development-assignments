<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Session Implicit Object</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 04</p><h1>Student Name in Session</h1>
<form method="post" action="session-student.jsp"><label>Enter student name</label>
<input type="text" name="studentName" required placeholder="e.g. Aarav Sharma"><button type="submit">Save in Session</button></form>
<% if("POST".equalsIgnoreCase(request.getMethod())) {
 String name=request.getParameter("studentName");
 if(name!=null && !name.trim().isEmpty()){ session.setAttribute("studentName",name.trim()); }
}
String savedName=(String)session.getAttribute("studentName");
%>
<% if(savedName!=null){ %><div class="notice">Student name stored in session: <b><%= savedName %></b></div><% } else { %><p class="muted">No student name has been saved in this session yet.</p><% } %>
<form method="post" action="session-student.jsp"><input type="hidden" name="clearSessionName" value="yes"><button type="submit">Clear Saved Name</button></form>
<% if("POST".equalsIgnoreCase(request.getMethod()) && "yes".equals(request.getParameter("clearSessionName"))){session.removeAttribute("studentName"); response.sendRedirect("session-student.jsp"); return;} %>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
