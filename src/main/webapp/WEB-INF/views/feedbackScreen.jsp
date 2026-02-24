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

.subtitle{
 color:#666;
 margin-bottom:20px;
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

/* FEEDBACK ITEM */
.feedback-item{
 background:#f9fafb;
 padding:20px;
 border-radius:12px;
 margin-bottom:15px;
}

.feedback-header{
 display:flex;
 justify-content:space-between;
 margin-bottom:10px;
}

.project-name{
 font-size:18px;
 font-weight:600;
}

.time{
 color:#777;
}

.reviewer{
 display:flex;
 align-items:center;
 gap:10px;
}

.reviewer img{
 width:40px;
 height:40px;
 border-radius:50%;
}

.reviewer-name{
 font-weight:600;
}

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

<a href="/viewFeedback" class="active">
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
<h1>Feedback from Admin</h1>
<input type="text" class="search" placeholder="Search projects...">
</div>

<p class="subtitle">
Review comments and feedback from your teacher or administrator
</p>

<div class="card">

<h3>Select Project</h3>

<select>
<option>Choose your project...</option>
<option>AI Chatbot</option>
<option>Fitness App</option>
<option>Weather App</option>
</select>

<!-- FEEDBACK 1 -->
<div class="feedback-item">

<div class="feedback-header">
<div class="project-name">AI Chatbot</div>
<div class="time">4 days ago</div>
</div>

<div class="reviewer">
<img src="https://cdn-icons-png.flaticon.com/512/219/219969.png">
<div>
<div class="reviewer-name">Ms. Smith</div>
<div>
Your initial documentation looks good. Make sure to detail the chatbot's interaction flow. Keep it up!
</div>
</div>
</div>

</div>

<!-- FEEDBACK 2 -->
<div class="feedback-item">

<div class="feedback-header">
<div class="project-name">Fitness App</div>
<div class="time">1 week ago</div>
</div>

<div class="reviewer">
<img src="https://cdn-icons-png.flaticon.com/512/219/219986.png">
<div>
<div class="reviewer-name">Mr. James</div>
<div>
The Fitness App is shaping up well. Consider adding more workout options and a progress tracker.
</div>
</div>
</div>

</div>

<!-- FEEDBACK 3 -->
<div class="feedback-item">

<div class="feedback-header">
<div class="project-name">Weather App</div>
<div class="time">2 weeks ago</div>
</div>

<div class="reviewer">
<img src="https://cdn-icons-png.flaticon.com/512/219/219988.png">
<div>
<div class="reviewer-name">Dr. Adams</div>
<div>
Great job on the Weather App! Make sure to check for any bugs in the data fetching process.
</div>
</div>
</div>

</div>

</div>

</div>

</div>

</body>
</html>