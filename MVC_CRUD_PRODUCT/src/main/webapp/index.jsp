
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Registration</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">

                <div class="card shadow">
                    <div class="card-header bg-primary text-white text-center">
                        <h3>Product Registration</h3>
                    </div>

                    <div class="card-body">
						<span class="text-success">${success }</span>
                        <form action="reg" method="post">

                            <!-- Product Name -->
                            <div class="mb-3">
                                <label class="form-label">Product Name</label>
                                <input type="text" class="form-control"
                                    placeholder="Enter product name" name="name" required>
                            </div>

                            <!-- Product Price -->
                            <div class="mb-3">
                                <label class="form-label">Product Price</label>
                                <input type="number" class="form-control"
                                    placeholder="Enter product price"
                                    min="0" step="0.01" name="price" required>
                            </div>

                            <!-- Product Quantity -->
                            <div class="mb-3">
                                <label class="form-label">Product Quantity</label>
                                <input type="number" class="form-control"
                                    placeholder="Enter quantity"
                                    min="1" name="qty" required>
                            </div>

                            <!-- Buttons -->
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success">
                                    Register Product
                                </button>

                                <button type="reset" class="btn btn-secondary">
                                    Reset
                                </button>
                                
                                <a href="display" class="btn btn-success">Display</a>
                            </div>

                        </form>

                    </div>
                </div>

            </div>
        </div>
    </div>

</body>
</html>
