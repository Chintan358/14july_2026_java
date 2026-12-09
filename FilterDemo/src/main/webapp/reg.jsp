<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Form</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">

                <div class="card shadow">
                    <div class="card-header bg-primary text-white text-center">
                        <h3>Registration Form</h3>
                    </div>

                    <div class="card-body p-4">

                        <form action="reg" method="post">

                            <!-- Username -->
                            <div class="mb-3">
                                <label class="form-label">Username</label>
                                <input type="text" class="form-control"
                                    placeholder="Enter username" name="uname"
                                    value="<%=request.getParameter("uname")!=null?request.getParameter("uname"):""%>"
                                     >
                                 <span style="color: red">${unameErr}</span> 
                            </div>

                            <!-- Email -->
                            <div class="mb-3">
                                <label class="form-label">Email Address</label>
                                <input type="text" class="form-control"
                                    placeholder="Enter email" name="email" 
                                    value="<%=request.getParameter("email")!=null?request.getParameter("email"):""%>"
                                    >
                                     <span style="color: red">${emailErr}</span> 
                            </div>

                            <!-- Phone -->
                            <div class="mb-3">
                                <label class="form-label">Phone Number</label>
                                <input type="text" class="form-control"
                                    placeholder="Enter phone number"
                                    name="phone"
                                    value="<%=request.getParameter("phone")!=null?request.getParameter("phone"):""%>"
                                    >
                                     <span style="color: red">${phoneErr}</span> 
                            </div>

                            <!-- Password -->
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <input type="password" class="form-control"
                                    placeholder="Enter password" name="pass" 
                                    value="<%=request.getParameter("pass")!=null?request.getParameter("pass"):""%>"
                                    >
                             <span style="color: red">${passErr}</span> 
                            </div>

                            <!-- Confirm Password -->
                            <div class="mb-3">
                                <label class="form-label">Confirm Password</label>
                                <input type="password" class="form-control"
                                    placeholder="Confirm password" name="cpass"
                                    value="<%=request.getParameter("cpass")!=null?request.getParameter("cpass"):""%>"
                                     >
                           <span style="color: red">${cpassErr}</span> 
                            </div>

                          

                            <!-- Submit -->
                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary">
                                    Register
                                </button>
                            </div>

                        </form>

                    </div>

                    

                </div>

            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
