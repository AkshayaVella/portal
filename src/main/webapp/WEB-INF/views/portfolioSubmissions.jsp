<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Manage Portfolio Submissions</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
 margin:0;
 font-family:'Segoe UI',sans-serif;
 background:#f2f5f9;
}

.wrapper{
 display:flex;
 height:100vh;
}

/* Sidebar */
.sidebar{
 width:230px;
 background:#1e293b;
 color:white;
 padding:20px;
}

.sidebar h2{
 text-align:center;
 margin-bottom:30px;
}

.sidebar a{
 display:block;
 color:white;
 padding:12px;
 margin:8px 0;
 text-decoration:none;
 border-radius:8px;
}

.sidebar a:hover{
 background:#3b82f6;
}

/* Main */
.main{
 flex:1;
 padding:25px;
}

.table-box{
 background:white;
 padding:20px;
 border-radius:12px;
 box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

table{
 width:100%;
 border-collapse:collapse;
}

th,td{
 padding:12px;
 text-align:left;
 border-bottom:1px solid #ddd;
}

.progress{
 height:8px;
 background:#e5e7eb;
 border-radius:10px;
}

.bar{
 height:8px;
 background:#22c55e;
 border-radius:10px;
}

.btn{
 padding:6px 12px;
 background:#3b82f6;
 color:white;
 border-radius:6px;
 text-decoration:none;
 font-size:14px;
}

.btn-green{
 background:#22c55e;
}

.btn:hover{
 opacity:0.9;
}

</style>
</head>

<body>

<div class="wrapper">

<!-- Sidebar -->
<div class="sidebar">
<h2>Admin Panel</h2>
<a href="/adminDashboard"><i class="fa fa-home"></i> Dashboard</a>
<a href="/portfolioSubmissions"><i class="fa fa-folder"></i> Portfolio Submissions</a>
<a href="/"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<!-- Main -->
<div class="main">

<h2>Manage Portfolio Submissions</h2>

<div class="table-box">

<table>

<tr>
<th>Student</th>
<th>Project</th>
<th>Dept</th>
<th>Progress</th>
<th>Status</th>
<th>Action</th>
</tr>

<!-- Row 1 -->
<tr>
<td>Mark Johnson</td>
<td>AI Chatbot Application</td>
<td>CSE</td>
<td>
<div class="progress">
<div class="bar" style="width:90%"></div>
</div>
</td>
<td>Pending Review</td>
<td>
<a class="btn"
href="/reviewSubmission?student=Mark Johnson&project=AI Chatbot Application&dept=CSE&status=Pending Review">
Review</a>
</td>
</tr>

<!-- Row 2 -->
<tr>
<td>Sarah Lee</td>
<td>3D Modeling & Animation</td>
<td>Design</td>
<td>
<div class="progress">
<div class="bar" style="width:70%"></div>
</div>
</td>
<td>Under Review</td>
<td>
<a class="btn"
href="/reviewSubmission?student=Sarah Lee&project=3D Modeling & Animation&dept=Design&status=Under Review">
Review</a>
</td>
</tr>

<!-- Row 3 -->
<tr>
<td>David Carter</td>
<td>Weather Forecast System</td>
<td>IT</td>
<td>
<div class="progress">
<div class="bar" style="width:55%"></div>
</div>
</td>
<td>Needs Changes</td>
<td>
<a class="btn"
href="/reviewSubmission?student=David Carter&project=Weather Forecast System&dept=IT&status=Needs Changes">
Review</a>
</td>
</tr>

<!-- Row 4 -->
<tr>
<td>Olivia Brown</td>
<td>Mobile Fitness App</td>
<td>CSE</td>
<td>
<div class="progress">
<div class="bar" style="width:100%"></div>
</div>
</td>
<td>Completed</td>
<td>
<a class="btn btn-green"
href="/feedback?student=Olivia Brown&project=Mobile Fitness App&dept=CSE&status=Completed">
Feedback</a>
</td>
</tr>

<!-- Row 5 -->
<tr>
<td>Emily Davis</td>
<td>Portfolio Website</td>
<td>CSE</td>
<td>
<div class="progress">
<div class="bar" style="width:40%;background:red"></div>
</div>
</td>
<td>Rejected</td>
<td>
<a class="btn btn-green"
href="/feedback?student=Emily Davis&project=Portfolio Website&dept=CSE&status=Rejected">
Feedback</a>
</td>
</tr>

</table>

</div>
</div>
</div>

</body>
</html>