<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Review Submission</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
 margin:0;
 font-family:'Segoe UI',sans-serif;
 background:#f3f6fb;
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
 padding:40px;
}

/* Card */
.card{
 background:white;
 max-width:750px;
 margin:auto;
 padding:30px;
 border-radius:12px;
 box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

/* Header */
.card h2{
 margin-bottom:20px;
}

/* Info rows */
.row{
 display:flex;
 gap:20px;
 margin-bottom:15px;
}

.label{
 width:160px;
 font-weight:bold;
}

/* Progress */
.progress{
 height:10px;
 background:#e5e7eb;
 border-radius:10px;
 overflow:hidden;
}

.bar{
 height:100%;
 background:#22c55e;
}

/* Textarea */
textarea{
 width:100%;
 height:120px;
 padding:10px;
 border-radius:8px;
 border:1px solid #ccc;
 resize:none;
}

/* Buttons */
.actions{
 margin-top:25px;
 text-align:center;
}

.btn{
 padding:10px 22px;
 border:none;
 border-radius:8px;
 color:white;
 font-size:15px;
 cursor:pointer;
 margin:0 5px;
}

.btn-yellow{background:#facc15;}
.btn-green{background:#22c55e;}
.btn-red{background:#ef4444;}

.btn:hover{opacity:0.9;}

</style>

</head>

<body>

<div class="wrapper">

<!-- Sidebar -->
<div class="sidebar">
<h2>Admin Panel</h2>
<a href="/adminDashboard">Dashboard</a>
<a href="/portfolioSubmissions">Submissions</a>
<a href="/">Logout</a>
</div>

<!-- Main -->
<div class="main">

<div class="card">

<h2>Review Portfolio Submission</h2>

<div class="row">
<div class="label">Student:</div>
<div>${param.student}</div>
</div>

<div class="row">
<div class="label">Project Title:</div>
<div>${param.project}</div>
</div>

<div class="row">
<div class="label">Department:</div>
<div>${param.dept}</div>
</div>

<div class="row">
<div class="label">Status:</div>
<div>${param.status}</div>
</div>

<div class="row">
<div class="label">Progress:</div>
<div style="width:60%">
<div class="progress">
<div class="bar" style="width:${param.progress};"></div>
</div>
</div>
</div>

<hr>

<h3>Write your review comments</h3>

<textarea placeholder="Enter feedback here..."></textarea>

<div class="actions">

<button class="btn btn-yellow">Request Changes</button>
<button class="btn btn-green">Approve</button>
<button class="btn btn-red">Reject</button>

</div>

</div>

</div>

</div>

</body>
</html>