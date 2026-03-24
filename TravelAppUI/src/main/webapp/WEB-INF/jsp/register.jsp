<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .register-box {
        background: #ffffff;
        padding: 25px;
        width: 360px;
        border-radius: 6px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .register-box h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    .register-box input {
        width: 100%;
        padding: 8px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    .register-box button {
        width: 100%;
        padding: 9px;
        background-color: #28a745;
        color: #fff;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    .register-box button:hover {
        background-color: #218838;
    }

    .login-link {
        text-align: center;
        margin-top: 12px;
    }

    .login-link a {
        text-decoration: none;
        color: #007bff;
    }

    .login-link a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="register-box">
    <h2>User Registration</h2>

    <form action="/booking/register" method="post">

        <input type="text" name="name" placeholder="Full Name" required />

        <input type="text" name="username" placeholder="Username" required />

        <input type="password" name="password" placeholder="Password" required />

        <input type="email" name="email" placeholder="Email" required />

        <input type="text" name="mobile" placeholder="Mobile Number" required />

        <input type="text" name="address" placeholder="Address" required />

        <button type="submit">Register</button>
    </form>

    <div class="login-link">
        <p>Already have an account?
            <a href="/booking/login">Login here</a>
        </p>
    </div>
</div>

</body>
</html>
