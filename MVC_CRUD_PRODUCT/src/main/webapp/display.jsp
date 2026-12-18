<%@page import="model.Product"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product List</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <div class="container mt-5">

        <h2 class="text-center mb-4">Product List</h2>

        <div class="card shadow">

            <div class="card-header bg-primary text-white">
                <h5 class="mb-0">Product Details</h5>
            </div>

            <div class="card-body">

                <table class="table table-bordered table-striped table-hover text-center">

                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Product Name</th>
                            <th>Price (₹)</th>
                            <th>Quantity</th>
                        </tr>
                    </thead>

                    <tbody>
                       
                      <%--  <%
                       ArrayList<Product> products = (ArrayList)request.getAttribute("products");
                       for(Product p : products)
                       { %>
                    	   <tr>
                           <td><%=p.getId() %></td>
                           <td><%=p.getName() %></td>
                           <td><%=p.getPrice() %></td>
                           <td><%=p.getQty() %></td>
                           </tr>
                       <%}
                       %> --%>
                       
                       <c:forEach var="dt" items="${products}">
                       <tr>
                           <td>${dt.getId()}</td>
                           <td>${dt.getName()}</td>
                           <td>${dt.getPrice()}</td>
                           <td>${dt.getQty()}</td>
                           </tr>
                       </c:forEach>
                        

                       
                    </tbody>

                </table>

            </div>

				<div class="card-footer text-muted text-end">
                <a href="index.jsp" class="btn btn-danger">Add Product</a>
            </div>
            <div class="card-footer text-muted text-end">
               <%--  Total Products: <%=products.size() %> --%>
            </div>

        </div>

    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
    