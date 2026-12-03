<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
</head>
<body>
		<h1>User Login</h1>
		<span>${err }</span>
		<br>
		<form action="login" method="post">
		<input type="text" name="uname" placeholder="Enter username">
		<input type="password" name="pass" placeholder="Enter password">
		<input type="submit">
		</form>
		
		<br>
		<a href="reg.jsp">New user ? Register here</a>
</body>
</html>