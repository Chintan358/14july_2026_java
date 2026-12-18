<%@page import="java.util.Scanner"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true" errorPage="error.jsp"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
</head>
<body>
 <jsp:include page="header.jsp"></jsp:include><br>
			<%--  --%>${msg}

			<!-- <h1>Hello</h1> -->
			
			
			<%-- <%
				for(int i=0;i<=10;i++)
				{ %>
					<h1><%=i%></h1>
				<%}
			%> --%>


			<%-- <%!
				private int i=0;
			%> --%>

			<%-- <%
				Scanner sc  = new Scanner();
			%> --%>
			
			<%
					//int i = 10;
					//int j = i/0;
					
					/* int a[] = new int[5];
					a[10] = 45; */
					out.print("<h1>Hello</h1>");
					
			
			%>
</body>
</html>