<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String username=request.getParameter("username");
String password=request.getParameter("password");
if(username==null || password==null || !username.equals("student") || !password.equals("1234")){
 response.sendRedirect("login.jsp"); return;
}
session.setAttribute("loggedInUser",username);
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Welcome</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 05</p><h1>Welcome, <%= session.getAttribute("loggedInUser") %>!</h1>
<div class="notice">You have successfully logged in. This personalized message is displayed using the username stored in the session.</div>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
