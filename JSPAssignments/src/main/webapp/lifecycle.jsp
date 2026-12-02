<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
public void jspInit(){ System.out.println("[JSP LIFE CYCLE] jspInit() called - lifecycle.jsp initialized."); }
public void jspDestroy(){ System.out.println("[JSP LIFE CYCLE] jspDestroy() called - lifecycle.jsp destroyed."); }
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>JSP Life Cycle</title><link rel="stylesheet" href="css/style.css"></head>
<body><main class="panel"><p class="muted">PRACTICAL 03</p><h1>JSP Life Cycle Demonstration</h1>
<div class="notice"><b>Check the Tomcat console or logs.</b><br>When this JSP is first requested, jspInit() is called once. The JSP container handles the request through the generated _jspService() method. When the JSP servlet is taken out of service, jspDestroy() is called.</div>
<p><b>Current request time:</b> <%= new java.util.Date() %></p>
<p>Refresh this page to generate another request. Initialization does not run on every refresh.</p>
<a class="button" href="index.jsp">Back to Home</a></main></body></html>
