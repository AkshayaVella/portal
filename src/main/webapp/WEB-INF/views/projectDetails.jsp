<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Project Details</title>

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

.sidebar a{
 display:block;
 padding:12px;
 margin:8px 0;
 color:white;
 text-decoration:none;
 border-radius:8px;
}

.sidebar a:hover{
 background:#3b82f6;
}

.main{
 flex:1;
 padding:40px;
}

.details-card{
 background:white;
 padding:30px;
 border-radius:15px;
 box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.title{
 font-size:26px;
 font-weight:600;
 margin-bottom:15px;
}

.info{
 margin-bottom:10px;
 color:#555;
}

.back-btn{
 display:inline-block;
 margin-top:20px;
 padding:8px 18px;
 background:#3b82f6;
 color:white;
 border-radius:8px;
 text-decoration:none;
}
</style>
</head>

<body>

<%
String title = request.getParameter("title");
%>

<div class="wrapper">

<div class="sidebar">
<a href="/studentDashboard">
<i class="fa fa-home"></i> Dashboard
</a>

<a href="/myProjects">
<i class="fa fa-folder"></i> My Projects
</a>

<a href="/">
<i class="fa fa-sign-out-alt"></i> Logout
</a>
</div>

<div class="main">

<div class="details-card">

<div class="title"><%= title %></div>

<div class="info"><strong>Submitted:</strong> Today</div>

<div class="info">
<strong>Description:</strong><br>
This is the detailed description of the project.
Here you can show complete information, uploaded files,
status, admin feedback, progress etc.
</div>

<a href="/myProjects" class="back-btn">
← Back to My Projects
</a>

</div>

</div>
</div>

</body>
</html>