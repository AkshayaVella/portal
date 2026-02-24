<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Edit Portfolio</title>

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
 margin-bottom:25px;
}

/* CARD */
.card{
 background:white;
 padding:30px;
 border-radius:18px;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

label{
 font-weight:600;
 display:block;
 margin-top:15px;
}

input[type=text], textarea{
 width:100%;
 padding:10px;
 border-radius:8px;
 border:1px solid #ccc;
 margin-top:6px;
}

textarea{
 resize:none;
 height:120px;
}

/* IMAGE UPLOAD */
.upload-img{
 margin-top:10px;
 display:flex;
 align-items:center;
 gap:15px;
}

.upload-img img{
 width:50px;
 height:50px;
 border-radius:50%;
}

.upload-img button{
 padding:8px 15px;
 border:none;
 background:#e5e7eb;
 border-radius:8px;
 cursor:pointer;
}

/* CHECKBOXES */
.skills{
 display:flex;
 gap:20px;
 margin-top:10px;
}

.skills label{
 font-weight:normal;
}

/* BUTTON */
.save-btn{
 margin-top:30px;
 background:#3b82f6;
 color:white;
 padding:12px 40px;
 border:none;
 border-radius:10px;
 font-size:16px;
 cursor:pointer;
 display:block;
 margin-left:auto;
 margin-right:auto;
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

<a href="/viewFeedback">
<i class="fa fa-comment"></i> Feedback
</a>

<a href="/updatePortfolio" class="active">
<i class="fa fa-briefcase"></i> My Portfolio
</a>

<a href="/">
<i class="fa fa-sign-out-alt"></i> Logout
</a>

</div>

<!-- MAIN -->
<div class="main">

<div class="header">
<h1>Edit Portfolio</h1>
<input type="text" class="search" placeholder="Search projects...">
</div>

<p class="subtitle">Update your portfolio details and bio.</p>

<div class="card">

<label>Full Name</label>
<input type="text" value="John Doe">

<label>Profile Picture</label>
<div class="upload-img">
<img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">
<button>Upload Image</button>
</div>

<label>Bio</label>
<textarea>
Aspiring computer science student interested in AI, web development, and mobile apps.
</textarea>

<label>Skills & Interests</label>

<div class="skills">
<label><input type="checkbox" checked> AI & Machine Learning</label>
<label><input type="checkbox" checked> Web Development</label>
<label><input type="checkbox" checked> Mobile Apps</label>
<label><input type="checkbox"> 3D Modeling</label>
</div>

<button class="save-btn" onclick="saveMsg()">Save Changes</button>

</div>

</div>

</div>

<script>
function saveMsg(){
 alert("Portfolio updated successfully!");
}
</script>

</body>
</html>