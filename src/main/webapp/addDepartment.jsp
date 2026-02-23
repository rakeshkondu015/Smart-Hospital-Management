<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Department | Admin Panel</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: #f4f6f9;
        }

        .card {
            border-radius: 15px;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container mt-5 col-md-6">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="text-center mb-4">
            <i class="fa-solid fa-building fa-3x text-primary"></i>
            <h2 class="mt-2 font-weight-bold">Add Department</h2>
            <p class="text-muted">
                Admin can create new hospital departments
            </p>
        </div>

        <hr>

        <!-- Form -->
        <form action="AddDepartmentServlet" method="post">

            <!-- Department Name -->
            <div class="form-group">
                <label>
                    <i class="fa fa-hospital text-success"></i>
                    Department Name
                </label>

                <input type="text"
                       name="departmentName"
                       class="form-control"
                       placeholder="Eg: Cardiology, Orthopedics..."
                       required>
            </div>

            <!-- Buttons Row -->
            <div class="row mt-4">

                <!-- Save Button -->
                <div class="col-md-6">
                    <button type="submit"
                            class="btn btn-primary btn-block btn-custom">
                        <i class="fa fa-save"></i> Save
                    </button>
                </div>

                <!-- Back Button -->
                <div class="col-md-6">
                    <a href="adminDashboard.jsp"
                       class="btn btn-secondary btn-block btn-custom">
                        <i class="fa fa-arrow-left"></i> Back
                    </a>
                </div>

            </div>

        </form>

    </div>

</div>

</body>
</html>
