<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>

body{
    background:#0f172a;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
    font-family:Arial;
}

.login-box{
    background:#1e293b;
    padding:40px;
    border-radius:15px;
    width:350px;
    color:white;
}

input{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
}

button{
    width:100%;
    padding:12px;
    margin-top:20px;
    border:none;
    border-radius:8px;
    background:#38bdf8;
    color:white;
    font-size:16px;
    cursor:pointer;
}

</style>

</head>
<body>

<div class="login-box">

    <h2>Radiance Admin Login</h2>

    <form action="AdminLoginServlet" method="post">

        <input type="text" name="username"
        placeholder="Username" required>

        <input type="password" name="password"
        placeholder="Password" required>

        <button type="submit">
            Login
        </button>

    </form>

</div>

</body>
</html>