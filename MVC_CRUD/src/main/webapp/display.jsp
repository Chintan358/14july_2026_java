<%@page import="model.Student"%>
<%@page import="java.util.ArrayList"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Display Students</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="card shadow border-0">

            <div class="card-header bg-primary text-white py-3">
                <h3 class="mb-0">Student Details</h3>
            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table table-bordered table-hover align-middle text-center mb-0">

                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Age</th>
                                <th colspan="2">Action</th>
                            </tr>
                        </thead>

                        <tbody>

                            <%
                              ArrayList<Student> al = (ArrayList)request.getAttribute("students");

                              for(Student st : al)
                              {
                            %>

                                <tr>
                                    <td><%=st.getId()%></td>
                                    <td><%=st.getName()%></td>
                                    <td><%=st.getEmail()%></td>
                                    <td><%=st.getAge()%></td>
                                    <td><a href="update?action=delete&id=<%=st.getId()%>" class="btn btn-danger">Delete</a></td>
                                    <td><a href="update?action=update&id=<%=st.getId()%>" class="btn btn-primary">Update</a></td>
                                </tr>

                            <%
                              }
                            %>

                        </tbody>

                    </table>

                </div>

            </div>

			<div class="card-footer text-muted text-center">
                <a href="index.jsp" class="btn btn-success">Add Student</a>
            </div>
            <div class="card-footer text-muted text-center">
                Student Management System
            </div>

        </div>

    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
