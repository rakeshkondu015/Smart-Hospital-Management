<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.DoctorAppointmentDAO,java.sql.*" %>

<%
if(session.getAttribute("doctorId")==null){
    response.sendRedirect("doctorLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Doctor Appointments</title>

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
            background: #198754;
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
                <i class="fa-solid fa-calendar-check text-success"></i>
                Patient Appointments
            </h3>

            <a href="doctorDashboard.jsp" class="btn btn-secondary">
                <i class="fa fa-arrow-left"></i> Back
            </a>
        </div>

        <p class="text-muted">
            View patient bookings and update appointment status.
        </p>

        <hr>

        <!-- Appointment Table -->
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Patient Name</th>
                        <th>Slot Date</th>
                        <th>Time</th>
                        <th>Status</th>
                        <th width="250px">Action</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    int doctorId = (int) session.getAttribute("doctorId");

                    DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
                    ResultSet rs = dao.getAppointmentsDetailed(doctorId);

                    while(rs.next()){

                        int appointmentId = rs.getInt("appointment_id");
                        String status = rs.getString("appointment_status");
                %>

                    <tr>
                        <td><%=appointmentId%></td>

                        <td>
                            <i class="fa fa-user text-primary"></i>
                            <%=rs.getString("patient_name")%>
                        </td>

                        <td><%=rs.getString("slot_date")%></td>

                        <td>
                            <%=rs.getString("start_time")%> -
                            <%=rs.getString("end_time")%>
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

                        <!-- Action Buttons -->
                        <td>
                            <a href="AppointmentStatusServlet?id=<%=appointmentId%>&status=APPROVED"
                               class="btn btn-success btn-sm">
                                <i class="fa fa-check"></i> Approve
                            </a>

                            <a href="AppointmentStatusServlet?id=<%=appointmentId%>&status=REJECTED"
                               class="btn btn-danger btn-sm">
                                <i class="fa fa-times"></i> Reject
                            </a>
                        </td>

                    </tr>

                <% } %>
                </tbody>

            </table>
        </div>

    </div>

</div>

</body>
</html>
