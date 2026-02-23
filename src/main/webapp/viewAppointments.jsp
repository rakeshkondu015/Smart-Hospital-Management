<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.AppointmentDAO,java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Appointments | Admin Panel</title>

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

        .card {
            border-radius: 15px;
        }

        .table th {
            background: #003366;
            color: white;
        }

        .badge {
            font-size: 13px;
            padding: 8px 12px;
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="font-weight-bold">
                <i class="fa-solid fa-calendar-check text-warning"></i>
                Appointment Records
            </h3>

            <a href="adminDashboard.jsp" class="btn btn-secondary">
                <i class="fa fa-arrow-left"></i> Back
            </a>
        </div>

        <p class="text-muted">
            Admin can monitor all patient appointments with doctors.
        </p>

        <hr>

        <!-- Appointment Table -->
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Patient Name</th>
                        <th>Doctor Name</th>
                        <th>Status</th>
                        <th>Booking Date</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    ResultSet rs = new AppointmentDAO().getAllAppointmentsDetailed();

                    while(rs.next()){
                        String status = rs.getString("appointment_status");
                %>

                    <tr>
                        <td><%=rs.getInt("appointment_id")%></td>

                        <td>
                            <i class="fa fa-user text-success"></i>
                            <%=rs.getString("patient_name")%>
                        </td>

                        <td>
                            <i class="fa fa-user-doctor text-primary"></i>
                            <%=rs.getString("doctor_name")%>
                        </td>

                        <!-- Status Badge -->
                        <td>
                            <% if(status.equals("PENDING")) { %>
                                <span class="badge badge-warning">PENDING</span>
                            <% } else if(status.equals("APPROVED")) { %>
                                <span class="badge badge-success">APPROVED</span>
                            <% } else if(status.equals("REJECTED")) { %>
                                <span class="badge badge-danger">REJECTED</span>
                            <% } else { %>
                                <span class="badge badge-secondary"><%=status%></span>
                            <% } %>
                        </td>

                        <td><%=rs.getTimestamp("booking_date")%></td>
                    </tr>

                <% } %>
                </tbody>

            </table>
        </div>

    </div>

</div>

</body>
</html>
