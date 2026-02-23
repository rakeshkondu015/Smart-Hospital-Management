<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Doctor Login | Smart Hospital</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: linear-gradient(to right, #e8f5e9, #f1f8ff);
            min-height: 100vh;
        }

        .login-card {
            border-radius: 15px;
        }

        .doctor-icon {
            font-size: 55px;
            color: #28a745;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: bold;
        }

        .links a {
            text-decoration: none;
        }

        .links a:hover {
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
                <i class="fa-solid fa-user-doctor doctor-icon"></i>
            </div>

            <!-- Title -->
            <h3 class="text-center font-weight-bold">
                Doctor Login
            </h3>

            <p class="text-center text-muted">
                Access your appointments & manage slots
            </p>

            <hr>

            <!-- Login Form -->
            <form action="DoctorLoginServlet" method="post">

                <!-- Email -->
                <div class="form-group">
                    <label><i class="fa fa-envelope"></i> Email</label>
                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="Enter Email"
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
                        class="btn btn-success btn-block btn-custom">
                    <i class="fa fa-sign-in-alt"></i> Login
                </button>

            </form>

            <!-- Error Message -->
            <p class="text-danger text-center mt-3">
                ${msg}
            </p>

            <!-- Navigation Links -->
            <div class="text-center links mt-3">
                <p class="mb-1">
                    👨‍💼 <a href="adminLogin.jsp">Admin Login</a>
                </p>
                <p class="mb-0">
                    🧑 <a href="login.jsp">Patient Login</a>
                </p>
            </div>

        </div>

        <!-- Footer -->
        <p class="text-center text-muted mt-4">
            © 2026 Smart Hospital System | Doctor Portal
        </p>

    </div>
</div>

</body>
</html>
