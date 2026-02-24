<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Add New Project</title>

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

/* ---------- SIDEBAR ---------- */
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

/* ---------- MAIN ---------- */
.main{
 flex:1;
 padding:40px;
}

/* ---------- FORM CARD ---------- */
.form-card{
 background:white;
 border-radius:15px;
 padding:35px;
 max-width:900px;
 box-shadow:0 6px 20px rgba(0,0,0,0.1);
}

label{
 font-weight:600;
 display:block;
 margin:20px 0 8px;
}

input,textarea{
 width:100%;
 padding:12px;
 border-radius:8px;
 border:1px solid #ccc;
 font-size:15px;
}

textarea{
 min-height:120px;
 resize:none;
}

/* ---------- UPLOAD ---------- */
.upload-box{
 margin-top:15px;
 border:2px dashed #c7d2fe;
 padding:40px;
 text-align:center;
 border-radius:12px;
 background:#eef2ff;
 cursor:pointer;
}

.upload-box i{
 font-size:40px;
 color:#4f46e5;
}

.upload-box p{
 margin-top:10px;
 color:#555;
}

/* FILE NAME DISPLAY */
.file-name{
 margin-top:10px;
 font-size:14px;
 color:#1e40af;
 font-weight:600;
}

/* ---------- BUTTON ---------- */
.btn{
 margin-top:25px;
 background:#4f46e5;
 color:white;
 border:none;
 padding:12px 35px;
 border-radius:10px;
 font-size:16px;
 cursor:pointer;
}

.btn:hover{
 background:#4338ca;
}

/* ---------- TOAST ---------- */
.toast{
 position:fixed;
 top:30px;
 right:30px;
 background:#22c55e;
 color:white;
 padding:15px 25px;
 border-radius:10px;
 box-shadow:0 5px 15px rgba(0,0,0,0.2);
 font-size:16px;
 display:none;
 z-index:999;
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

<a href="/addProject" class="active">
<i class="fa fa-plus"></i> Add Project
</a>

<a href="/myProjects">
<i class="fa fa-folder"></i> My Projects
</a>

<a href="/">
<i class="fa fa-sign-out-alt"></i> Logout
</a>

</div>

<!-- MAIN -->
<div class="main">

<div class="form-card">

<h1>Add New Project</h1>

<form id="projectForm">

<label>Project Title</label>
<input type="text" required>

<label>Project Description</label>
<textarea required></textarea>

<label>Upload Media</label>

<div class="upload-box" onclick="document.getElementById('file').click()">
<i class="fa fa-cloud-upload"></i>
<p>Click to upload file</p>
</div>

<input type="file" id="file" onchange="showFileName()">

<div id="fileName" class="file-name"></div>

<label>Set Due Date</label>
<input type="date">

<button type="submit" class="btn">Create Project</button>

</form>

</div>

</div>

</div>

<!-- TOAST -->
<div id="toast" class="toast">
✅ Project Successfully Created!
</div>

<!-- SCRIPT -->
<script>

function showFileName(){
   var fileInput = document.getElementById("file");
   var fileName = fileInput.files[0].name;
   document.getElementById("fileName").innerText =
        "Selected File: " + fileName;
}

document.getElementById("projectForm").addEventListener("submit",function(e){

 e.preventDefault();

 document.getElementById("toast").style.display="block";

 setTimeout(()=>{
   document.getElementById("toast").style.display="none";
 },3000);

 this.reset();
 document.getElementById("fileName").innerText="";

});

</script>

</body>
</html>