<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Portal Login</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;

    background: url("/images/bg.png") no-repeat center center fixed;
    background-size: cover;

    display:flex;
    justify-content:center;
    align-items:center;
}

/* Glass Card */
.login-card{
    width:380px;
    background: rgba(255,255,255,0.9);
    padding:35px;
    border-radius:18px;
    box-shadow:0px 10px 30px rgba(0,0,0,0.5);
    text-align:center;
    backdrop-filter: blur(8px);
}

/* Title */
.login-card h2{
    margin-bottom:25px;
    color:#2c3e50;
}

/* Inputs & Select */
.login-card input,
.login-card select{
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:15px;
}

.login-card input:focus,
.login-card select:focus{
    outline:none;
    border-color:#6c5ce7;
}

/* Button */
.login-card button{
    width:100%;
    padding:12px;
    margin-top:15px;
    background: linear-gradient(to right,#6c5ce7,#0984e3);
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.login-card button:hover{
    background: linear-gradient(to right,#0984e3,#6c5ce7);
    transform:scale(1.02);
}

/* Link */
.login-card a{
    display:block;
    margin-top:15px;
    text-decoration:none;
    color:#0984e3;
    font-weight:500;
}

.login-card a:hover{
    text-decoration:underline;
}

/* Mobile */
@media(max-width:480px){
    .login-card{
        width:90%;
    }
}
</style>

</head>

<body>

<div class="login-card">

<h2>Student Portal Login</h2>

<form action="/login" method="post">

<input type="text" name="email" placeholder="Enter Email" required>

<input type="password" name="password" placeholder="Enter Password" required>

<!-- 🔥 Role Selection -->
<select name="role" required>
    <option value="">Select Role</option>
    <option value="STUDENT">Student</option>
    <option value="ADMIN">Admin</option>
</select>

<button type="submit">Login</button>

</form>

<a href="/register">Create New Account</a>

</div>

</body>
</html>
