<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Index</title>
<script src="https://code.jquery.com/jquery-4.1.0.min.js"></script>

<script type="text/javascript">

	$(document).ready(function(){
		console.log("hello")
	})
	
	/* function search(){
		var q = $("#q").val()
		
		$.get("search",{q},function(rt){
			alert(rt)
		})	
	} */
	
	
	function search(q){
		
		
		
		$.get("search",{q},function(rt){
			
			$("#data").html(rt)
		})	
	}
	
	
</script>


</head>
<body>
				
			<!-- 	<input type="text" name="q" id="q">
				<button onclick="search()">Submit</button> -->
				
				
		<input type="text" onkeyup="search(value)">		
			<div id="data"></div>	
				
</body>
</html>