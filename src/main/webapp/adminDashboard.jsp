<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: #f4f6f9;
        }

        .sidebar {
            height: 100vh;
            background: #003366;
            color: white;
            padding-top: 30px;
        }

        .sidebar a {
            color: white;
            display: block;
            padding: 12px;
            margin: 8px 0;
            border-radius: 8px;
            text-decoration: none;
        }

        .sidebar a:hover {
            background: #0059b3;
        }

        .card-box {
            border-radius: 15px;
            transition: 0.3s;
        }

        .card-box:hover {
            transform: scale(1.03);
        }
    </style>
</head>

<body>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <a class="navbar-brand font-weight-bold" href="#">
        🏥 Smart Hospital - Admin Panel
    </a>

    <div class="ml-auto">
        <a href="LogoutServlet" class="btn btn-danger btn-sm">
            <i class="fa fa-sign-out-alt"></i> Logout
        </a>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h5 class="text-center mb-4">
                👨‍💼 Admin Menu
            </h5>

            <a href="adminDashboard.jsp">
                <i class="fa fa-home"></i> Dashboard
            </a>

            <a href="addDoctor.jsp">
                <i class="fa fa-user-doctor"></i> Add Doctor
            </a>

            <a href="viewDoctors.jsp">
                <i class="fa fa-users"></i> View Doctors
            </a>

            <a href="viewDepartments.jsp">
                <i class="fa fa-building"></i> Manage Departments
            </a>

            <a href="viewAppointments.jsp">
                <i class="fa fa-calendar-check"></i> View Appointments
            </a>
        </div>

        <!-- Main Content -->
        <div class="col-md-10 mt-4">

            <h2 class="mb-4">Welcome Admin 👋</h2>
            <p class="text-muted">
                Manage Doctors, Departments and Appointments from one place.
            </p>

            <!-- Dashboard Cards -->
            <div class="row">

                <!-- Add Doctor -->
                <div class="col-md-3 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-user-doctor fa-3x text-success mb-3"></i>
                        <h5>Add Doctor</h5>
                        <a href="addDoctor.jsp" class="btn btn-success btn-sm mt-2">
                            Go
                        </a>
                    </div>
                </div>

                <!-- View Doctors -->
                <div class="col-md-3 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-users fa-3x text-info mb-3"></i>
                        <h5>View Doctors</h5>
                        <a href="viewDoctors.jsp" class="btn btn-info btn-sm mt-2">
                            Go
                        </a>
                    </div>
                </div>

                <!-- Departments -->
                <div class="col-md-3 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-building fa-3x text-primary mb-3"></i>
                        <h5>Departments</h5>
                        <a href="viewDepartments.jsp" class="btn btn-primary btn-sm mt-2">
                            Go
                        </a>
                    </div>
                </div>

                <!-- Appointments -->
                <div class="col-md-3 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-calendar-check fa-3x text-warning mb-3"></i>
                        <h5>Appointments</h5>
                        <a href="viewAppointments.jsp" class="btn btn-warning btn-sm mt-2">
                            Go
                        </a>
                    </div>
                </div>

            </div>

        </div>

    </div>
</div>

</body>
</html>
