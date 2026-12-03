<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
			<h1>User Registration</h1>
		<span>${msg}</span>
		<br>
		<form action="reg" method="post">
		<input type="text" name="uname" placeholder="Enter username">
		<input type="password" name="pass" placeholder="Enter password">
		<input type="submit">
		</form>
		<br>
		<a href="login.jsp">Already Register ? Login here</a>
</body>
</html>