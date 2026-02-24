<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
 margin:0;
 font-family:'Segoe UI',sans-serif;
 background:#f2f5f9;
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

/* Header */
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

/* Cards */
.cards{
 display:grid;
 grid-template-columns:repeat(4,1fr);
 gap:20px;
 margin-bottom:30px;
}

.card{
 background:white;
 padding:20px;
 border-radius:12px;
 box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.green{background:#d1fae5;}
.blue{background:#dbeafe;}
.yellow{background:#fef3c7;}
.purple{background:#ede9fe;}

.card h3{margin:0;}
.card p{font-size:28px;font-weight:bold;}

/* Table */
.table-box{
 background:white;
 padding:20px;
 border-radius:12px;
 box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

table{
 width:100%;
 border-collapse:collapse;
}

th,td{
 padding:12px;
 text-align:left;
 border-bottom:1px solid #ddd;
}

.status-pending{
 background:#fde68a;
 padding:5px 10px;
 border-radius:6px;
}

.status-complete{
 background:#bbf7d0;
 padding:5px 10px;
 border-radius:6px;
}

.btn{
 padding:6px 12px;
 background:#3b82f6;
 color:white;
 border-radius:6px;
 text-decoration:none;
}

.btn:hover{
 background:#2563eb;
}

</style>

</head>

<body>

<div class="wrapper">

<!-- SIDEBAR -->
<div class="sidebar">
<h2>Admin Panel</h2>

<a href="/adminDashboard"><i class="fa fa-home"></i> Dashboard</a>
<a href="/portfolioSubmissions"><i class="fa fa-folder"></i> Submissions</a>
<a href="#"><i class="fa fa-users"></i> Students</a>
<a href="#"><i class="fa fa-gear"></i> Settings</a>
<a href="/"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<!-- MAIN -->
<div class="main">

<div class="header">
<h1>Admin Dashboard</h1>

<input type="text"
       id="searchInput"
       class="search"
       placeholder="Search student or project..."
       onkeyup="filterTable()">

</div>

<!-- CARDS -->
<div class="cards">

<div class="card green">
<h3>Total Submissions</h3>
<p>32</p>
</div>

<div class="card blue">
<h3>Pending Review</h3>
<p>8</p>
</div>

<div class="card yellow">
<h3>Under Review</h3>
<p>5</p>
</div>

<div class="card purple">
<h3>Completed</h3>
<p>19</p>
</div>

</div>

<!-- TABLE -->
<div class="table-box">

<h2>Recent Portfolio Submissions</h2>

<table id="dataTable">

<tr>
<th>Student</th>
<th>Project</th>
<th>Submitted</th>
<th>Status</th>
<th>Action</th>
</tr>

<tr>
<td>Mark Johnson</td>
<td>AI Chatbot</td>
<td>1 hr ago</td>
<td><span class="status-pending">Pending</span></td>
<td><a class="btn" href="#">View</a></td>
</tr>

<tr>
<td>Sarah Lee</td>
<td>3D Modeling</td>
<td>3 hrs ago</td>
<td><span class="status-pending">Pending</span></td>
<td><a class="btn" href="#">View</a></td>
</tr>

<tr>
<td>David Carter</td>
<td>Weather App</td>
<td>6 hrs ago</td>
<td><span class="status-pending">Under Review</span></td>
<td><a class="btn" href="#">View</a></td>
</tr>

<tr>
<td>Olivia Brown</td>
<td>Fitness App</td>
<td>1 day ago</td>
<td><span class="status-complete">Completed</span></td>
<td><a class="btn" href="#">View</a></td>
</tr>

</table>

</div>

</div>

</div>

<!-- SEARCH SCRIPT -->
<script>

function filterTable() {

    var input = document.getElementById("searchInput");
    var filter = input.value.toLowerCase();
    var table = document.getElementById("dataTable");
    var rows = table.getElementsByTagName("tr");

    for (var i = 1; i < rows.length; i++) {

        var student = rows[i].getElementsByTagName("td")[0];
        var project = rows[i].getElementsByTagName("td")[1];

        if (student && project) {

            var sText = student.textContent.toLowerCase();
            var pText = project.textContent.toLowerCase();

            if (sText.includes(filter) || pText.includes(filter)) {
                rows[i].style.display = "";
            } else {
                rows[i].style.display = "none";
            }

        }
    }
}

</script>

</body>
</html>
