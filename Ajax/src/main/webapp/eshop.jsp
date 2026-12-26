<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://code.jquery.com/jquery-4.1.0.min.js"></script>
<script type="text/javascript">
		
		function search(q)
		{
			$.get("display",{q},function(rt){
				$("#data").html(rt)
			})
		}

</script>
</head>
<body>
		
		<input type="text" onkeyup="search(value)">
		<div id="data"></div>
		
		
</body>

	


</html>