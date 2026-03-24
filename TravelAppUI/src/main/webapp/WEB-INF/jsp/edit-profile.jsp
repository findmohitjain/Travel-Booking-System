<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="true"%>
<%@ page import="com.simplilearn.travel.entity.User"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: #f4f6f9;
}

/* Header */
.header {
    background: #2c3e50;
    color: white;
    padding: 15px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.header .user-info {
    font-size: 14px;
}

.header form button {
    background: red;
    border: none;
    padding: 8px 15px;
    color: white;
    cursor: pointer;
    border-radius: 4px;
}

/* Container */
.container {
    width: 420px;
    margin: 40px auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

.container h3 {
    text-align: center;
    margin-bottom: 15px;
}

/* Inputs */
input, button {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    background: #007bff;
    color: white;
    border: none;
    cursor: pointer;
}

button:hover {
    background: #0056b3;
}

/* Suggestions */
.suggestions {
    border: 1px solid #ccc;
    max-height: 150px;
    overflow-y: auto;
    display: none;
    background: #fff;
}

.suggestions div {
    padding: 8px;
    cursor: pointer;
}

.suggestions div:hover {
    background: #eee;
}

/* Fare Box */
#fareContainer {
    margin-top: 15px;
    padding: 10px;
    background: #e9f7ef;
    border-radius: 5px;
}

/* Cancel */
#cancelBtn {
    background: #6c757d;
    margin-top: 10px;
}
</style>
</head>

<body>

<div class="header">
    <div class="user-info">
        <b><%= user.getName() %></b> | <%= user.getUsername() %>
    </div>

    <div style="display:flex; gap:10px;">
        <a href="profile" style="color:white; text-decoration:none; padding:8px 12px; background:#17a2b8; border-radius:4px;">
            Edit Profile
        </a>

        <form action="logout" method="get">
            <button type="submit">Logout</button>
        </form>
    </div>
</div>
<h2>Edit Profile</h2>

<form action="updateProfile" method="post">
    <input type="hidden" name="id" value="<%= user.getId() %>">

    <label>Name</label>
    <input type="text" name="name" value="<%= user.getName() %>" required>

    <label>Username</label>
    <input type="text" name="username" value="<%= user.getUsername() %>" required>

    <button type="submit">Update</button>
</form>

<a href="dashboard">Back</a>

</body>
</html>
