<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Feedback</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
 margin:0;
 font-family:'Segoe UI',sans-serif;
 background:#f3f4f6;
}

/* Layout */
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
 padding:30px;
}

/* Card */
.card{
 background:white;
 padding:25px;
 border-radius:12px;
 box-shadow:0 4px 10px rgba(0,0,0,0.1);
 width:70%;
}

h2{
 margin-bottom:20px;
}

/* Info Table */
table{
 width:100%;
 border-collapse:collapse;
 margin-bottom:20px;
}

th,td{
 padding:12px;
 border:1px solid #e5e7eb;
}

th{
 width:150px;
 background:#f1f5f9;
 text-align:left;
}

/* Status */
.status-completed{
 background:#22c55e;
 color:white;
 padding:6px 12px;
 border-radius:6px;
}

.status-rejected{
 background:#ef4444;
 color:white;
 padding:6px 12px;
 border-radius:6px;
}

/* Feedback Box */
textarea{
 width:100%;
 height:160px;
 padding:12px;
 border-radius:8px;
 border:1px solid #ccc;
 resize:none;
 font-size:15px;
}

/* Buttons */
.buttons{
 display:flex;
 justify-content:space-between;
 margin-top:20px;
}

.btn{
 padding:10px 18px;
 border:none;
 border-radius:8px;
 font-size:15px;
 cursor:pointer;
}

.btn-back{
 background:#e5e7eb;
}

.btn-submit{
 background:#22c55e;
 color:white;
}

.btn-back:hover{background:#d1d5db;}
.btn-submit:hover{opacity:0.9;}

</style>

</head>

<body>

<div class="wrapper">

<!-- Sidebar -->
<div class="sidebar">
<h2>Admin Panel</h2>
<a href="/adminDashboard">Dashboard</a>
<a href="/portfolioSubmissions">Portfolio Submissions</a>
<a href="/">Logout</a>
</div>

<!-- Main -->
<div class="main">

<h2>Feedback</h2>

<div class="card">

<table>
<tr>
<th>Student</th>
<td><%= request.getParameter("student") %></td>
</tr>

<tr>
<th>Project</th>
<td><%= request.getParameter("project") %></td>
</tr>

<tr>
<th>Dept</th>
<td><%= request.getParameter("dept") %></td>
</tr>

<tr>
<th>Status</th>
<td>
<%
String status = request.getParameter("status");

if("Completed".equals(status)){
%>
<span class="status-completed">Completed</span>
<%
}else{
%>
<span class="status-rejected"><%= status %></span>
<%
}
%>
</td>
</tr>
</table>

<h3>Feedback</h3>

<form action="#" method="post">

<textarea placeholder="Enter feedback here..."></textarea>

<div class="buttons">

<a href="/portfolioSubmissions">
<button type="button" class="btn btn-back">
<i class="fa fa-arrow-left"></i> Back
</button>
</a>

<button type="submit" class="btn btn-submit">
Submit Feedback
</button>

</div>

</form>

</div>

</div>

</div>

</body>
</html>