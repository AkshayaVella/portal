<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Create Account</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;

    background: url("/images/register.png") no-repeat center center fixed;
    background-size: cover;

    display:flex;
    justify-content:center;
    align-items:center;
}

/* Glass Card */
.register-card{
    width:420px;
    background: rgba(255,255,255,0.9);
    padding:35px;
    border-radius:18px;
    box-shadow:0px 10px 30px rgba(0,0,0,0.5);
    text-align:center;
    backdrop-filter: blur(8px);
}

/* Title */
.register-card h2{
    margin-bottom:25px;
    color:#2c3e50;
}

/* Inputs */
.register-card input,
.register-card select{
    width:100%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:15px;
}

.register-card input:focus,
.register-card select:focus{
    outline:none;
    border-color:#6c5ce7;
}

/* Button */
.register-card button{
    width:100%;
    padding:12px;
    margin-top:15px;
    background: linear-gradient(to right,#00b894,#0984e3);
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.register-card button:hover{
    background: linear-gradient(to right,#0984e3,#00b894);
    transform:scale(1.02);
}

/* Link */
.register-card a{
    display:block;
    margin-top:15px;
    text-decoration:none;
    color:#0984e3;
    font-weight:500;
}

.register-card a:hover{
    text-decoration:underline;
}

/* Mobile */
@media(max-width:480px){
    .register-card{
        width:90%;
    }
}
</style>

</head>

<body>

<div class="register-card">

<h2>Create Account</h2>

<form action="/registerUser" method="post">

<input type="text" name="name" placeholder="Full Name" required>

<input type="email" name="email" placeholder="Email Address" required>

<input type="password" name="password" placeholder="Password" required>

<select name="role" required>
    <option value="">Select Role</option>
    <option value="STUDENT">STUDENT</option>
    <option value="ADMIN">ADMIN</option>
</select>

<button type="submit">Register</button>

<a href="/">Already have an account? Login</a>

</form>

</div>

</body>
</html>
