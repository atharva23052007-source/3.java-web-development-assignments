<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Campus Desk | Student Registration</title>
<style>
*{box-sizing:border-box}body{margin:0;padding:32px 16px;font-family:Arial,sans-serif;background:#f4f1e9;color:#26352e}.wrap{max-width:940px;margin:25px auto;display:grid;grid-template-columns: .85fr 1.15fr;background:#fff;border-radius:16px;overflow:hidden;box-shadow:0 12px 35px #26352e18}.intro{background:#244b3c;color:#fff;padding:42px 32px;display:flex;flex-direction:column;justify-content:space-between}.tag{font-size:12px;letter-spacing:2px;text-transform:uppercase;color:#c9ddc9}.intro h1{font-size:30px;line-height:1.2;margin:24px 0 12px}.intro p{color:#dce8df;line-height:1.6;font-size:14px}.stamp{border-top:1px solid #ffffff35;padding-top:18px;font-size:12px;color:#dce8df}.form-area{padding:38px 42px}.form-area h2{margin:0;color:#244b3c;font-size:23px}.sub{color:#77827b;font-size:13px;margin:8px 0 25px}.field{margin:16px 0}.field label{display:block;font-size:13px;font-weight:bold;margin-bottom:7px;color:#35483e}.field input,.field select{width:100%;padding:12px 13px;border:1px solid #d9dfd8;border-radius:7px;background:#fbfcfa;font-size:14px;outline:none}.field input:focus,.field select:focus{border-color:#54836b;box-shadow:0 0 0 3px #54836b18}.actions{display:flex;align-items:center;gap:18px;margin-top:23px;flex-wrap:wrap}button{border:0;background:#d17b4b;color:white;padding:12px 20px;border-radius:7px;font-weight:bold;cursor:pointer}button:hover{background:#b96539}.link{color:#315d49;font-size:13px;text-decoration:none;font-weight:bold}.link:hover{text-decoration:underline}.error{background:#fff0ed;color:#a33325;padding:10px;border-radius:6px;font-size:13px}@media(max-width:680px){.wrap{grid-template-columns:1fr;margin:0}.intro{padding:25px}.intro h1{font-size:25px}.stamp{margin-top:22px}.form-area{padding:28px 22px}}
</style>
</head>
<body>
<div class="wrap">
<section class="intro">
  <div><div class="tag">Campus Desk / 01</div><h1>Your campus journey starts here.</h1><p>Complete the short registration form to add your details to the student directory.</p></div>
  <div class="stamp">STUDENT SERVICES &nbsp; • &nbsp; REGISTRATION PORTAL</div>
</section>
<section class="form-area">
<h2>Student Registration</h2><p class="sub">Please enter the details below.</p>
<% if (request.getAttribute("error") != null) { %><p class="error"><%= request.getAttribute("error") %></p><% } %>
<form action="register" method="post">
<div class="field"><label>Full Name</label><input name="name" required maxlength="80" placeholder="Enter your full name"></div>
<div class="field"><label>Email Address</label><input type="email" name="email" required maxlength="120" placeholder="name@example.com"></div>
<div class="field"><label>Phone Number</label><input name="phone" required maxlength="20" placeholder="Enter phone number"></div>
<div class="field"><label>Course</label><select name="course" required><option value="">Choose your course</option><option>Computer Engineering</option><option>Information Technology</option><option>Mechanical Engineering</option><option>Electronics Engineering</option><option>Other</option></select></div>
<div class="actions"><button type="submit">Complete Registration →</button><a class="link" href="students">View student directory</a></div>
</form>
</section>
</div>
</body></html>
