<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://code.jquery.com/jquery-4.1.0.min.js"></script>
<script type="text/javascript">

		$(document).ready(function(){
			getCountries()
		})


		function getCountries()
		{
			$.get("countries",{},function(rt){
				$("#country").html(rt)
			})
		}
		
		function getStates(cid)
		{
			$.get("states",{cid},function(rt){
				$("#state").html(rt)
			})
		}
		
		
		function getCities(sid)
		{
			$.get("cities",{sid},function(rt){
				$("#city").html(rt)
			})
		}


</script>
</head>
<body>
<input type="text">
			<select id="country" name="country" onchange="getStates(value)">
			<option>---Select Country---</option>
			</select>
			
			<select id="state" name="state" onchange="getCities(value)">
			<option>---Select State---</option>
			</select>
			
			
			<select id="city" name="city">
			<option>---Select City---</option>
			</select>
</body>
</html>