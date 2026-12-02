<%@ page import="java.util.List,com.assignment.registration.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Campus Desk | Student Directory</title>
<style>
*{box-sizing:border-box}body{margin:0;padding:34px 16px;background:#f4f1e9;color:#26352e;font-family:Arial,sans-serif}.panel{max-width:1000px;margin:20px auto;background:white;border-radius:14px;padding:30px;box-shadow:0 10px 30px #26352e14}.top{display:flex;justify-content:space-between;align-items:center;gap:15px;flex-wrap:wrap;border-bottom:1px solid #e7ebe5;padding-bottom:20px;margin-bottom:20px}.eyebrow{font-size:11px;letter-spacing:2px;color:#698273;text-transform:uppercase}h1{color:#244b3c;margin:7px 0;font-size:26px}.desc{color:#78827b;font-size:13px;margin:0}.back{background:#244b3c;color:white;text-decoration:none;padding:11px 15px;border-radius:7px;font-size:13px}.table-wrap{overflow-x:auto}table{width:100%;border-collapse:collapse;min-width:650px}th{background:#edf3ed;color:#315541;font-size:12px;text-transform:uppercase;letter-spacing:.5px;text-align:left;padding:14px 12px}td{padding:14px 12px;border-bottom:1px solid #edf0eb;font-size:13px}tr:hover td{background:#fbfcf9}.number{color:#bd7046;font-weight:bold}.empty{text-align:center;color:#77827b;padding:28px}footer{margin-top:20px;color:#89928b;font-size:11px;text-align:right}@media(max-width:600px){.panel{padding:22px 16px}}
</style></head><body>
<div class="panel"><div class="top"><div><div class="eyebrow">Campus Desk / Directory</div><h1>Registered Students</h1><p class="desc">Student details submitted through the registration portal.</p></div><a class="back" href="index.jsp">+ Add student</a></div>
<div class="table-wrap"><table><tr><th>No.</th><th>Student name</th><th>Email address</th><th>Phone</th><th>Course</th></tr>
<% List<Student> students = (List<Student>) request.getAttribute("students"); int i=1;
if (students != null && !students.isEmpty()) { for (Student s : students) { %>
<tr><td class="number"><%= i++ %></td><td><%= s.getName() %></td><td><%= s.getEmail() %></td><td><%= s.getPhone() %></td><td><%= s.getCourse() %></td></tr>
<% } } else { %><tr><td colspan="5" class="empty">No students registered yet. Add the first student to get started.</td></tr><% } %>
</table></div><footer>CAMPUS DESK &nbsp; • &nbsp; STUDENT RECORDS</footer></div>
</body></html>
