<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%! private long square(long n){return n*n;} private long cube(long n){return n*n*n;} %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Square and Cube</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 02</p><h1>Square and Cube Calculator</h1>
<form method="get" action="square-cube.jsp"><label>Enter an integer</label>
<input type="number" name="number" required value="<%= request.getParameter("number")==null?"":request.getParameter("number") %>">
<button type="submit">Calculate</button></form>
<% if(request.getParameter("number")!=null && !request.getParameter("number").isBlank()) {
 try { long n=Long.parseLong(request.getParameter("number")); %>
 <div class="notice"><p>Number: <b><%=n%></b></p><p>Square: <b><%=square(n)%></b></p><p>Cube: <b><%=cube(n)%></b></p></div>
 <% } catch(NumberFormatException ex) { %><p class="notice">Please enter a valid whole number within the supported range.</p><% } } %>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
