<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Upload Project Files</title>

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
 margin-bottom:25px;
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
 border-radius:15px;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

/* DROPDOWN */
select{
 width:100%;
 padding:10px;
 border-radius:8px;
 border:1px solid #ccc;
 margin-bottom:20px;
}

/* UPLOAD BOX */
.upload-box{
 border:2px dashed #cbd5f5;
 padding:40px;
 text-align:center;
 border-radius:12px;
 background:#f8fafc;
 cursor:pointer;
}

.upload-box i{
 font-size:40px;
 color:#3b82f6;
}

.upload-box p{
 margin-top:10px;
 color:#555;
}

input[type=file]{
 display:none;
}

/* FILE LIST */
#fileList{
 list-style:none;
 padding:0;
 margin-top:15px;
}

#fileList li{
 background:#e0e7ff;
 margin:6px auto;
 padding:8px 12px;
 width:70%;
 border-radius:6px;
 color:#1e293b;
 font-weight:500;
}

/* BUTTON */
.upload-btn{
 margin-top:25px;
 display:block;
 background:#3b82f6;
 color:white;
 padding:10px 25px;
 border:none;
 border-radius:8px;
 font-size:16px;
 cursor:pointer;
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

<a href="/uploadFiles" class="active">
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
<h1>Upload Project Files</h1>
<input type="text" class="search" placeholder="Search files...">
</div>

<div class="card">

<h3>Select Project</h3>

<select>
<option>Select your project...</option>
<option>AI Chatbot</option>
<option>3D Modeling</option>
<option>Weather App</option>
</select>

<!-- UPLOAD AREA -->
<div class="upload-box" onclick="document.getElementById('fileInput').click()">

<i class="fa fa-cloud-upload-alt"></i>

<p><b>Drag & drop your files here or click to upload</b></p>
<p>You can upload images, videos, and documents</p>

<ul id="fileList"></ul>

</div>

<input type="file" id="fileInput" multiple onchange="showFileNames(this)">

<button class="upload-btn" onclick="uploadSuccess()">
Upload Files
</button>

</div>

</div>

</div>

<!-- SCRIPT -->
<script>

function showFileNames(input){

 let list = document.getElementById("fileList");
 list.innerHTML = "";

 for(let file of input.files){
   let li = document.createElement("li");
   li.textContent = file.name;
   list.appendChild(li);
 }

}

function uploadSuccess(){
 alert("Files uploaded successfully!");
}

</script>

</body>
</html>