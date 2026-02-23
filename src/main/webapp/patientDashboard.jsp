<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
if(session.getAttribute("patientId")==null){
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Patient Dashboard</title>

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
            background: #ffc107;
            padding-top: 30px;
        }

        .sidebar a {
            color: black;
            display: block;
            padding: 12px;
            margin: 8px 0;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
        }

        .sidebar a:hover {
            background: #ffdd57;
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
        🧑 Patient Portal - Smart Hospital
    </a>

    <div class="ml-auto">
        <a href="PatientLogoutServlet" class="btn btn-danger btn-sm">
            <i class="fa fa-sign-out-alt"></i> Logout
        </a>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h5 class="text-center mb-4">
                Patient Menu
            </h5>

            <a href="patientDashboard.jsp">
                <i class="fa fa-home"></i> Dashboard
            </a>

            <a href="bookAppointment.jsp">
                <i class="fa fa-calendar-plus"></i> Book Appointment
            </a>

            <a href="myAppointments.jsp">
                <i class="fa fa-history"></i> Appointment History
            </a>

        </div>

        <!-- Main Content -->
        <div class="col-md-10 mt-4">

            <h2 class="mb-3">Welcome Patient 👋</h2>
            <p class="text-muted">
                Book appointments easily and track your medical visits.
            </p>

            <!-- Dashboard Cards -->
            <div class="row">

                <!-- Book Appointment -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-calendar-plus fa-3x text-success mb-3"></i>
                        <h5>Book Appointment</h5>
                        <p class="text-muted">
                            Select doctor and available slot for booking.
                        </p>
                        <a href="bookAppointment.jsp"
                           class="btn btn-success btn-sm">
                            Book Now
                        </a>
                    </div>
                </div>

                <!-- Appointment History -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-history fa-3x text-info mb-3"></i>
                        <h5>My Appointments</h5>
                        <p class="text-muted">
                            View your appointment booking history.
                        </p>
                        <a href="myAppointments.jsp"
                           class="btn btn-info btn-sm">
                            View History
                        </a>
                    </div>
                </div>

                <!-- Logout -->
                <div class="col-md-4 mb-4">
                    <div class="card shadow card-box text-center p-4">
                        <i class="fa fa-sign-out-alt fa-3x text-danger mb-3"></i>
                        <h5>Logout</h5>
                        <p class="text-muted">
                            Securely exit from patient portal.
                        </p>
                        <a href="PatientLogoutServlet"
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
