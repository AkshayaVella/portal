<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>My Projects</title>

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

.main{
 flex:1;
 padding:30px;
}

.header{
 display:flex;
 justify-content:space-between;
 align-items:center;
 margin-bottom:30px;
}

.search{
 padding:10px;
 width:260px;
 border-radius:8px;
 border:1px solid #ccc;
}

/* PROJECT CARDS */
.projects{
 display:grid;
 grid-template-columns:repeat(3,1fr);
 gap:25px;
}

.project-card{
 background:white;
 border-radius:15px;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
 overflow:hidden;
}

.project-content{
 padding:20px;
}

.project-title{
 font-size:20px;
 font-weight:600;
}

.project-time{
 color:#777;
 font-size:14px;
 margin-bottom:10px;
}

.project-desc{
 color:#555;
 margin-bottom:15px;
}

.status{
 display:inline-block;
 padding:6px 12px;
 border-radius:8px;
 font-weight:500;
}

.pending{background:#fef3c7;color:#92400e;}
.review{background:#fde68a;color:#92400e;}

.view-btn{
 float:right;
 padding:6px 14px;
 background:#3b82f6;
 color:white;
 border-radius:8px;
 text-decoration:none;
}

</style>
</head>

<body>

<div class="wrapper">

<div class="sidebar">

<div class="profile">
<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">
<h3>John Doe</h3>
<p>Student</p>
</div>

<a href="/studentDashboard">
<i class="fa fa-home"></i> Dashboard
</a>

<a href="/myProjects" class="active">
<i class="fa fa-folder"></i> My Projects
</a>

<a href="/addProject">
<i class="fa fa-plus"></i> Add Project
</a>

<a href="/">
<i class="fa fa-sign-out-alt"></i> Logout
</a>

</div>

<div class="main">

<div class="header">
<h1>My Projects</h1>
<input type="text" class="search" placeholder="Search projects...">
</div>

<div class="projects">

<!-- Project 1 -->
<div class="project-card">
<div class="project-content">
<div class="project-title">AI Chatbot</div>
<div class="project-time">Submitted 1 hour ago</div>
<div class="project-desc">
Development of an AI-powered chatbot.
</div>
<span class="status pending">Pending</span>
<a href="/projectDetails?title=AI Chatbot"
   class="view-btn">View</a>
</div>
</div>

<!-- Project 2 -->
<div class="project-card">
<div class="project-content">
<div class="project-title">3D Modeling</div>
<div class="project-time">Submitted 3 hours ago</div>
<div class="project-desc">
Creation of a 3D model for a game design project.
</div>
<span class="status pending">Pending</span>
<a href="/projectDetails?title=3D Modeling"
   class="view-btn">View</a>
</div>
</div>

<!-- Project 3 -->
<div class="project-card">
<div class="project-content">
<div class="project-title">Weather App</div>
<div class="project-time">Submitted 6 hours ago</div>
<div class="project-desc">
A weather forecasting application.
</div>
<span class="status review">Under Review</span>
<a href="/projectDetails?title=Weather App"
   class="view-btn">View</a>
</div>
</div>

</div>

</div>
</div>

</body>
</html>