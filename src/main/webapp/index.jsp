
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

   <meta charset="UTF-8">

    <title>Smart Hospital System</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- FontAwesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap"
          rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f8fbff;
        }

        /* Navbar */
        .navbar {
            background: white;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.08);
        }

        .navbar-brand {
            font-weight: 700;
            color: #003366 !important;
        }

        /* Hero Section */
        .hero {
            height: 420px;
            border-radius: 20px;
            background: linear-gradient(to right, rgba(0,51,102,0.85), rgba(0,153,255,0.65)),
                        url("https://images.unsplash.com/photo-1586773860418-d37222d8fce3")
                        no-repeat center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            margin-top: 25px;
        }

        .hero h1 {
            font-size: 3rem;
            font-weight: 700;
        }

        .hero p {
            font-size: 1.2rem;
            margin-top: 15px;
        }

        /* Premium Cards */
        .role-card {
            border-radius: 18px;
            padding: 30px;
            background: rgba(255,255,255,0.85);
            backdrop-filter: blur(10px);
            transition: 0.3s;
            border: none;
        }

        .role-card:hover {
            transform: translateY(-10px);
            box-shadow: 0px 8px 25px rgba(0,0,0,0.15);
        }

        .role-card i {
            font-size: 50px;
            margin-bottom: 15px;
        }

        /* Service Cards */
        .service-card {
            border-radius: 18px;
            transition: 0.3s;
            border: none;
        }

        .service-card:hover {
            transform: scale(1.05);
            box-shadow: 0px 6px 20px rgba(0,0,0,0.12);
        }

        /* Footer */
        footer {
            background: #003366;
            color: white;
            padding: 25px;
            margin-top: 60px;
            text-align: center;
            border-radius: 20px 20px 0 0;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="#">
            🏥 Smart Hospital System
        </a>

        <div class="ml-auto">
            <a href="#services" class="btn btn-outline-primary btn-sm mr-2">Services</a>
            <a href="#login" class="btn btn-primary btn-sm">Login</a>
        </div>
    </div>
</nav>

<div class="container">

    <!-- HERO SECTION -->
    <div class="hero shadow">
        <div>
            <h1>Smart Hospital Portal</h1>
            <p>Book Appointments • Manage Slots • Track History</p>

            <a href="#login" class="btn btn-light btn-lg mt-3">
                Get Started <i class="fa fa-arrow-right"></i>
            </a>
        </div>
    </div>

    <!-- ROLE LOGIN SECTION -->
    <div id="login" class="mt-5 text-center">
        <h2 class="font-weight-bold">Login As</h2>
        <p class="text-muted">Choose your role to continue</p>
    </div>

    <div class="row mt-4 text-center">

        <!-- Admin -->
        <div class="col-md-4 mb-4">
            <div class="card role-card shadow-sm">
                <i class="fa-solid fa-user-shield text-primary"></i>
                <h4 class="font-weight-bold">Admin</h4>
                <p>Manage doctors, departments & reports</p>
                <a href="adminLogin.jsp" class="btn btn-primary btn-block">
                    Admin Login
                </a>
            </div>
        </div>

        <!-- Doctor -->
        <div class="col-md-4 mb-4">
            <div class="card role-card shadow-sm">
                <i class="fa-solid fa-user-doctor text-success"></i>
                <h4 class="font-weight-bold">Doctor</h4>
                <p>Manage slots & approve appointments</p>
                <a href="doctorLogin.jsp" class="btn btn-success btn-block">
                    Doctor Login
                </a>
            </div>
        </div>

        <!-- Patient -->
        <div class="col-md-4 mb-4">
            <div class="card role-card shadow-sm">
                <i class="fa-solid fa-hospital-user text-warning"></i>
                <h4 class="font-weight-bold">Patient</h4>
                <p>Book appointments quickly and easily</p>
                <a href="login.jsp" class="btn btn-warning btn-block">
                    Patient Login
                </a>
            </div>
        </div>

    </div>

    <!-- SERVICES SECTION -->
    <div id="services" class="text-center mt-5">
        <h2 class="font-weight-bold">Our Services</h2>
        <p class="text-muted">Smart healthcare features in one platform</p>
    </div>

    <div class="row mt-4 text-center">

        <div class="col-md-4 mb-3">
            <div class="card service-card p-4 shadow-sm">
                <i class="fa-solid fa-calendar-check fa-3x text-info mb-3"></i>
                <h5>Online Booking</h5>
                <p>Book doctor appointments anytime easily.</p>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card service-card p-4 shadow-sm">
                <i class="fa-solid fa-clock fa-3x text-danger mb-3"></i>
                <h5>Slot Management</h5>
                <p>Doctors manage availability seamlessly.</p>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card service-card p-4 shadow-sm">
                <i class="fa-solid fa-file-medical fa-3x text-success mb-3"></i>
                <h5>Appointment History</h5>
                <p>Patients track bookings and status updates.</p>
            </div>
        </div>

    </div>

</div>

<!-- FOOTER -->
<footer>
    <h5>🏥 Smart Hospital Appointment & Slot Management System</h5>
    <p class="mb-0">© 2026 Developed by Rakesh 🚀</p>
</footer>

</body>
</html>
