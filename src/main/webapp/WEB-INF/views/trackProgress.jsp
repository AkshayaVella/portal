<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Track Progress</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
 margin:0;
 font-family:'Segoe UI',sans-serif;
 background:#f3f4f6;
}

.wrapper{
 display:flex;
 height:100vh;
}

/* SIDEBAR */
.sidebar{
 width:230px;
 background:#1e293b;
 color:white;
 padding:20px;
}

.profile{
 text-align:center;
 margin-bottom:30px;
}

.profile img{
 width:90px;
 height:90px;
 border-radius:50%;
 border:3px solid #3b82f6;
}

.sidebar a{
 display:block;
 padding:12px;
 margin:8px 0;
 color:white;
 text-decoration:none;
 border-radius:8px;
}

.sidebar a:hover,
.sidebar a.active{
 background:#3b82f6;
}

/* MAIN */
.main{
 flex:1;
 padding:30px;
}

.header{
 display:flex;
 justify-content:space-between;
 align-items:center;
 margin-bottom:10px;
}

.search{
 padding:10px;
 width:260px;
 border-radius:8px;
 border:1px solid #ccc;
}

/* CARD */
.card{
 background:white;
 padding:25px;
 border-radius:16px;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

/* SELECT */
select{
 width:100%;
 padding:10px;
 border-radius:8px;
 border:1px solid #ccc;
 margin-bottom:20px;
}

/* PROGRESS BAR */
.progress-text{
 text-align:center;
 font-weight:600;
 margin-bottom:10px;
}

.progress-bar{
 width:100%;
 height:10px;
 background:#e5e7eb;
 border-radius:10px;
 overflow:hidden;
 margin-bottom:25px;
}

.progress-fill{
 width:25%;
 height:100%;
 background:#facc15;
}

/* TABLE */
table{
 width:100%;
 border-collapse:collapse;
}

th,td{
 padding:12px;
 border-bottom:1px solid #ddd;
 text-align:left;
}

.status{
 padding:6px 14px;
 border-radius:8px;
 font-weight:600;
 display:inline-block;
}

.inprogress{ background:#fde68a; color:#92400e;}
.notstarted{ background:#bfdbfe; color:#1e40af;}
.completed{ background:#bbf7d0; color:#166534;}
.pending{ background:#ddd6fe; color:#5b21b6;}

</style>
</head>

<body>

<div class="wrapper">

<!-- SIDEBAR -->
<div class="sidebar">

<div class="profile">
<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">
<h3>John Doe</h3>
<p>Student</p>
</div>

<a href="/studentDashboard">
<i class="fa fa-home"></i> Dashboard
</a>

<a href="/addProject">
<i class="fa fa-plus"></i> Add Project
</a>

<a href="/uploadFiles">
<i class="fa fa-upload"></i> Upload Files
</a>

<a href="/trackProgress" class="active">
<i class="fa fa-chart-line"></i> Track Progress
</a>

<a href="/viewFeedback">
<i class="fa fa-comment"></i> Feedback
</a>

<a href="/updatePortfolio">
<i class="fa fa-briefcase"></i> My Portfolio
</a>

<a href="/">
<i class="fa fa-sign-out-alt"></i> Logout
</a>

</div>

<!-- MAIN -->
<div class="main">

<div class="header">
<h1>Track Progress</h1>
<input type="text" class="search" placeholder="Search projects...">
</div>

<p>Monitor the milestone progress of your ongoing projects.</p>

<div class="card">

<h3>Select Project</h3>

<select>
<option>Choose your project...</option>
<option>AI Chatbot</option>
<option>3D Modeling</option>
<option>Weather App</option>
</select>

<div class="progress-text">1 / 4 Milestones Completed</div>

<div class="progress-bar">
<div class="progress-fill"></div>
</div>

<table>

<tr>
<th>Milestone</th>
<th>Due Date</th>
<th>Status</th>
</tr>

<tr>
<td>Research & Planning</td>
<td>May 20, 2024</td>
<td><span class="status inprogress">In Progress</span></td>
</tr>

<tr>
<td>Initial Prototype</td>
<td>May 25, 2024</td>
<td><span class="status notstarted">Not Started</span></td>
</tr>

<tr>
<td>Testing & Feedback</td>
<td>May 30, 2024</td>
<td><span class="status completed">Completed</span></td>
</tr>

<tr>
<td>Final Presentation</td>
<td>June 5, 2024</td>
<td><span class="status pending">Pending</span></td>
</tr>

</table>

</div>

</div>

</div>

</body>
</html>