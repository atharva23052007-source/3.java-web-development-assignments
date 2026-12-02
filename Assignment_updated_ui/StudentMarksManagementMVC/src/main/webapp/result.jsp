
<%@ page import="com.assignment.marks.model.StudentMarks" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
StudentMarks student = (StudentMarks) request.getAttribute("student");
if (student == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GradeCraft | Performance Report</title>

<style>


body {
    background: #F8EDEF;
    color: #4A2632;
}

.report {
    background: #FFF9F6;
    box-shadow: 0 12px 34px #6D18351A;
    border: 1px solid #EBD5DC;
}

.banner {
    background: #6D1835;
    color: #FFFFFF;
}

.banner small {
    color: #F0C4D1;
}

.student-line {
    border-bottom-color: #EBD5DC;
}

.student-line strong {
    color: #6D1835;
}

.student-line span {
    color: #A17B89;
}

.roll {
    background: #F8EDEF;
    color: #78364D;
}

.marks-table td {
    border-bottom-color: #F0DDE3;
}

.marks-table td:last-child {
    color: #A83255;
}

.metric {
    background: #FFF1F4;
}

.metric span {
    color: #A17B89;
}

.metric strong {
    color: #6D1835;
}

.again {
    background: #A83255;
    color: #FFFFFF;
}

.again:hover {
    background: #6D1835;
}

.foot {
    color: #A17B89;
}


</style>
</head>

<body>

<div class="report">

    <header class="header">
        <div class="brand">GRADECRAFT / ACADEMIC ANALYTICS</div>
        <h1>Performance Report</h1>
        <p>Student assessment and subject-wise academic summary</p>
    </header>

    <main class="content">

        <div class="report-label">01 / STUDENT INFORMATION</div>

        <div class="student-info">

            <div>
                <span>STUDENT NAME</span>
                <strong><%= student.getName() %></strong>
            </div>

            <div class="roll">
                ROLL NO. &nbsp;
                <b><%= student.getRollNumber() %></b>
            </div>

        </div>

        <div class="subject-heading">02 / SUBJECT-WISE PERFORMANCE</div>

        <table class="marks-table">

            <tr>
                <th>SUBJECT</th>
                <th style="text-align:right">MARKS OBTAINED</th>
            </tr>

            <tr>
                <td>Java Programming</td>
                <td><%= student.getJavaMarks() %> / 100</td>
            </tr>

            <tr>
                <td>Database Management</td>
                <td><%= student.getDbmsMarks() %> / 100</td>
            </tr>

            <tr>
                <td>Web Technology</td>
                <td><%= student.getWebMarks() %> / 100</td>
            </tr>

        </table>

        <div class="subject-heading">03 / OVERALL RESULT</div>

        <div class="summary">

            <div class="metric">
                <span>TOTAL MARKS</span>
                <strong>
                    <%= student.getTotal() %>
                    <small>/ 300</small>
                </strong>
            </div>

            <div class="metric">
                <span>OVERALL PERCENTAGE</span>
                <strong>
                    <%= String.format("%.2f", student.getPercentage()) %>%
                </strong>
            </div>

        </div>

        <div class="status">
            <%= student.getResult() %>
            <small>FINAL ACADEMIC STATUS</small>
        </div>

        <div class="actions">

            <a href="index.jsp" class="back">
                ← &nbsp; NEW ASSESSMENT
            </a>

            <div class="footer">
                GRADECRAFT &nbsp; • &nbsp; STUDENT RECORD
            </div>

        </div>

    </main>

</div>

</body>
</html>
