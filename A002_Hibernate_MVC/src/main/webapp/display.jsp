<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Data</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <div class="container mt-5">

        <h2 class="text-center mb-4">User Details</h2>

        <table class="table table-bordered table-striped table-hover">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th colspan="2">Action</th>
                </tr>
            </thead>

            <tbody>
            
            <c:forEach var="dt" items="${users}">
                <tr>
                    <td>${dt.getId()}</td>
                    <td>${dt.getName() }</td>
                    <td>${dt.getEmail() }</td>
                    <td><a href="update?action=update&id=${dt.getId()}" class="btn btn-secondary">Update</a></td>
                     <td><a href="update?action=delete&id=${dt.getId()}" class="btn btn-danger">Delete</a></td>
                </tr>
		</c:forEach>
               
            </tbody>

        </table>
		<a href="index.jsp" class="btn btn-success">Back to Register</a>
    </div>

</body>
</html>
