<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>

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
 cursor:pointer;
 border:3px solid #3b82f6;
 object-fit:cover;
}

.profile h3{margin:10px 0 0;}
.profile p{font-size:14px;color:#cbd5f5;}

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
 margin-bottom:30px;
}

.search{
 padding:10px;
 width:260px;
 border-radius:8px;
 border:1px solid #ccc;
}

/* CARDS */
.cards{
 display:grid;
 grid-template-columns:repeat(3,1fr);
 gap:25px;
}

.card{
 background:white;
 border-radius:16px;
 overflow:hidden;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
 transition:0.3s;
}

.card:hover{transform:translateY(-5px);}

.card-top{
 padding:30px;
 text-align:center;
}

.icon-circle{
 width:70px;
 height:70px;
 border-radius:50%;
 display:flex;
 align-items:center;
 justify-content:center;
 margin:auto;
 font-size:30px;
}

.blue{background:#dbeafe;color:#1e40af;}
.green{background:#dcfce7;color:#166534;}
.orange{background:#ffedd5;color:#9a3412;}
.yellow{background:#fef3c7;color:#92400e;}
.purple{background:#ede9fe;color:#5b21b6;}
.teal{background:#ccfbf1;color:#115e59;}

.card-title{
 margin-top:15px;
 font-size:18px;
 font-weight:600;
}

.card-bottom{
 background:#f9fafb;
 padding:20px;
 text-align:center;
 color:#555;
}

.card-link{
 text-decoration:none;
 color:inherit;
}

</style>
</head>

<body>

<div class="wrapper">

<!-- SIDEBAR -->
<div class="sidebar">

<div class="profile">

<input type="file" id="profileInput"
accept="image/*" hidden
onchange="loadProfileImage(event)">

<img id="profileImage"
src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
onclick="document.getElementById('profileInput').click()">

<h3>John Doe</h3>
<p>Student</p>
<small style="color:#cbd5f5;">Click image to change</small>

</div>

<!-- DASHBOARD -->
<a href="/studentDashboard" class="active">
<i class="fa fa-home"></i> Dashboard
</a>

<a href="/addProject">
<i class="fa fa-plus"></i> Add Project
</a>

<a href="/myProjects">
<i class="fa fa-folder"></i> My Projects
</a>

<a href="/uploadFiles">
<i class="fa fa-upload"></i> Upload Files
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
<h1>Student Dashboard</h1>
<input type="text" class="search" placeholder="Search projects...">
</div>

<div class="cards">

<!-- ADD PROJECT -->
<a href="/addProject" class="card-link">
<div class="card">
<div class="card-top blue">
<div class="icon-circle blue">
<i class="fa fa-rocket"></i>
</div>
<div class="card-title">Add New Project</div>
</div>
<div class="card-bottom">
Start a new project and add to your portfolio
</div>
</div>
</a>

<a href="/myProjects" class="card-link">
<div class="card">
<div class="card-top green">
<div class="icon-circle green">
<i class="fa fa-folder-open"></i>
</div>
<div class="card-title">View My Projects</div>
</div>
<div class="card-bottom">
See list of all your submitted projects
</div>
</div>
</a>

<a href="/uploadFiles" class="card-link">

<div class="card">
<div class="card-top orange">
<div class="icon-circle orange">
<i class="fa fa-cloud-upload"></i>
</div>
<div class="card-title">Upload Project Files</div>
</div>

<div class="card-bottom">
Upload files and media related to project
</div>
</div>

</a>

<a href="/trackProgress" class="card-link">
<div class="card">
  <div class="card-top yellow">
    <div class="icon-circle yellow">
      <i class="fa fa-list-check"></i>
    </div>
    <div class="card-title">Track Progress</div>
  </div>
  <div class="card-bottom">
    Monitor milestones and updates
  </div>
</div>
</a>

<a href="/viewFeedback" class="card-link">
<div class="card">
  <div class="card-top purple">
    <div class="icon-circle purple">
      <i class="fa fa-comments"></i>
    </div>
    <div class="card-title">View Feedback from Admin</div>
  </div>
  <div class="card-bottom">
    Read comments from teacher/admin
  </div>
</div>
</a>

<a href="/updatePortfolio" class="card-link">

<div class="card">
  <div class="card-top green">
    <div class="icon-circle green">
      <i class="fa fa-user"></i>
    </div>
    <div class="card-title">Update Portfolio</div>
  </div>

  <div class="card-bottom">
    Edit profile, skills & bio
  </div>
</div>

</a>

</div>

</div>

</div>

<script>
function loadProfileImage(event){
 document.getElementById("profileImage")
 .src = URL.createObjectURL(event.target.files[0]);
}
</script>

</body>
</html>