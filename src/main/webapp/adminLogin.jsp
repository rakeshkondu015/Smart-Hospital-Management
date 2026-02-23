<!DOCTYPE html>
<html>
<head>
    <title>Admin Login | Smart Hospital</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: linear-gradient(to right, #e0f2fe, #f8fafc);
            min-height: 100vh;
        }

        .login-card {
            border-radius: 15px;
        }

        .login-icon {
            font-size: 50px;
            color: #007bff;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: bold;
        }

        .small-links a {
            text-decoration: none;
        }

        .small-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center"
     style="min-height: 100vh;">

    <div class="col-md-4">

        <div class="card login-card shadow-lg p-4">

            <!-- Icon -->
            <div class="text-center mb-3">
                <i class="fa-solid fa-user-shield login-icon"></i>
            </div>

            <!-- Title -->
            <h3 class="text-center font-weight-bold">
                Admin Login
            </h3>
            <p class="text-center text-muted">
                Smart Hospital Management System
            </p>

            <hr>

            <!-- Login Form -->
            <form action="AdminLoginServlet" method="post">

                <!-- Username -->
                <div class="form-group">
                    <label><i class="fa fa-user"></i> Username</label>
                    <input type="text"
                           name="username"
                           class="form-control"
                           placeholder="Enter Username"
                           required>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <label><i class="fa fa-lock"></i> Password</label>
                    <input type="password"
                           name="password"
                           class="form-control"
                           placeholder="Enter Password"
                           required>
                </div>

                <!-- Button -->
                <button type="submit"
                        class="btn btn-primary btn-block btn-custom">
                    <i class="fa fa-sign-in-alt"></i> Login
                </button>

            </form>

            <!-- Error Message -->
            <p class="text-danger text-center mt-3">
                ${msg}
            </p>

           

        </div>

        <!-- Footer -->
        <p class="text-center text-muted mt-4">
            © 2026 Smart Hospital System | Developed by Rakesh 
        </p>

    </div>
</div>

</body>
</html>

