
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GradeCraft | Marks Console</title>

<style> 

body {
    background: #F8EDEF;
    color: #4A2632;
}

.shell {
    background: #FFF9F6;
    box-shadow: 0 12px 34px #6D18351A;
    border: 1px solid #EBD5DC;
}

.head {
    background: #6D1835;
    color: #FFFFFF;
}

.head small {
    color: #F0C4D1;
}

.head p {
    color: #F8DDE5;
}

.section-title {
    color: #A83255;
}

.field label {
    color: #633448;
}

.field input {
    border-color: #E7CDD6;
    background: #FFFAFB;
    color: #4A2632;
}

.field input:focus {
    border-color: #A83255;
    box-shadow: 0 0 0 3px #A8325519;
}

.mark-box {
    background: #FFF1F4;
    border-color: #F0D9E0;
}

.mark-box label {
    color: #78364D;
}

.mark-box input {
    border-color: #E7CDD6;
    color: #4A2632;
}

.hint,
.note {
    color: #A17B89;
}

.error {
    background: #FCE8EC;
    color: #A32342;
}

button {
    background: #A83255;
    color: #FFFFFF;
}

button:hover {
    background: #6D1835;
}
</style>

</head>

<body>

<div class="container">

    <aside class="sidebar">

        <div class="brand">
            <div class="brand-icon">G</div>
            <div class="brand-name">GRADE<span>CRAFT</span></div>
        </div>

        <div class="side-label">WORKSPACE</div>

        <div class="side-item active">▦ &nbsp; Marks Entry</div>
        <div class="side-item">◈ &nbsp; Academic Records</div>
        <div class="side-item">▤ &nbsp; Performance Report</div>

        <div class="side-note">
            <strong>QUICK INSTRUCTIONS</strong>
            <p>
                Enter the student's roll number and full name.
                Add marks for all three subjects.
                Each subject is evaluated out of 100.
            </p>
        </div>

    </aside>

    <main class="main">

        <div class="topline">
            <small>ACADEMIC MANAGEMENT / 2026</small>
            <span class="session">● ENTRY MODE</span>
        </div>

        <div class="heading">
            <h1>Student <span>Assessment</span></h1>
            <p>Create an academic performance record by entering subject-wise marks.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>

        <form action="calculate" method="post">

            <div class="section-heading">
                <span class="section-number">01 /</span>
                STUDENT PROFILE
            </div>

            <div class="identity">

                <div class="field">
                    <label>ROLL NUMBER</label>
                    <input type="text" name="rollNumber"
                           required maxlength="20"
                           placeholder="e.g. 22">
                </div>

                <div class="field">
                    <label>FULL NAME</label>
                    <input type="text" name="name"
                           required maxlength="80"
                           placeholder="Enter student's full name">
                </div>

            </div>

            <div class="section-heading">
                <span class="section-number">02 /</span>
                SUBJECT ASSESSMENT
            </div>

            <div class="marks">

                <div class="mark-card">
                    <span class="subject-code">SUBJECT 01</span>
                    <label>Java Programming</label>
                    <input type="number" name="javaMarks"
                           min="0" max="100" required
                           placeholder="00">
                    <div class="hint">Maximum: 100 marks</div>
                </div>

                <div class="mark-card">
                    <span class="subject-code">SUBJECT 02</span>
                    <label>Database Management</label>
                    <input type="number" name="dbmsMarks"
                           min="0" max="100" required
                           placeholder="00">
                    <div class="hint">Maximum: 100 marks</div>
                </div>

                <div class="mark-card">
                    <span class="subject-code">SUBJECT 03</span>
                    <label>Web Technology</label>
                    <input type="number" name="webMarks"
                           min="0" max="100" required
                           placeholder="00">
                    <div class="hint">Maximum: 100 marks</div>
                </div>

            </div>

            <div class="footer">
                <span class="footer-note">
                    All fields are mandatory · Total: 300 marks
                </span>

                <button type="submit">GENERATE RESULT &nbsp; →</button>
            </div>

        </form>

    </main>

</div>

</body>
</html>
