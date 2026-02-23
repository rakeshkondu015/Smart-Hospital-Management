<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
if(session.getAttribute("doctorId")==null){
    response.sendRedirect("doctorLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Doctor Dashboard</title>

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
            background: #198754;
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
            background: #146c43;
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
        👨‍⚕️ Doctor Panel - Smart Hospital
    </a>

    <div class="ml-auto">
        <a href="DoctorLogoutServlet" class="btn btn-danger btn-sm">
            <i class="fa fa-sign-out-alt"></i> Logout
        </a>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h5 class="text-center mb-4">
                Doctor Menu
            </h5>

            <a href="doctorDashboard.jsp">
                <i class="fa fa-home"></i> Dashboard
            </a>

            <a href="manageSlots.jsp">
                <i class="fa fa-clock"></i> Manage Slots
            </a>

            <a href="viewAppointments.jsp">
                <i class="fa fa-calendar-check"></i> View Appointments
            </a>

        </div>

        <!-- Main Content -->
        <div class="col-md-10 mt-4">

            <h2 class="mb-3">Welcome Doctor 👋</h2>
            <p class="text-muted">
                Manage your availability slots and monitor patient appointments.
            </p>

            <!-- Dashboard Cards -->
            <div class="row">

                <!-- Manage Slots -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-clock fa-3x text-success mb-3"></i>
                        <h5>Manage Slots</h5>
                        <p class="text-muted">
                            Add or update your available time slots.
                        </p>
                        <a href="manageSlots.jsp"
                           class="btn btn-success btn-sm">
                            Go
                        </a>
                    </div>
                </div>

                <!-- View Appointments -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-calendar-check fa-3x text-info mb-3"></i>
                        <h5>View Appointments</h5>
                        <p class="text-muted">
                            Approve or reject patient bookings.
                        </p>
                        <a href="viewDoctorAppointment.jsp"
                           class="btn btn-info btn-sm">
                            Go
                        </a>
                    </div>
                </div>

                <!-- Logout -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-sign-out-alt fa-3x text-danger mb-3"></i>
                        <h5>Logout</h5>
                        <p class="text-muted">
                            Securely exit from doctor portal.
                        </p>
                        <a href="DoctorLogoutServlet"
                           class="btn btn-danger btn-sm">
                            Logout
                        </a>
                    </div>
                </div>

            </div>

        </div>

    </div>
</div>

</body>
</html>
