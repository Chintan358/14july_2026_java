<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
			<h1>Home</h1>
			<a href="logout">logout</a>
			
			<%
			int cuser = (int)application.getAttribute("cuser");
			int tuser = (int)application.getAttribute("tuser");
			%>
			
			<h1>Current user : <%=cuser %> </h1>
			<h1>Total User : <%=tuser %></h1>
</body>
</html>