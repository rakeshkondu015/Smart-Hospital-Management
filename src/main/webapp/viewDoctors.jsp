<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.DoctorDAO,com.vcube.model.Doctor,java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Doctors | Admin Panel</title>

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

        .btn-custom {
            border-radius: 20px;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="font-weight-bold">
                <i class="fa-solid fa-user-doctor text-primary"></i>
                Doctor Management
            </h3>

            <a href="adminDashboard.jsp" class="btn btn-secondary btn-custom">
                <i class="fa fa-arrow-left"></i> Back
            </a>
        </div>

        <p class="text-muted">
            Admin can view, enable/disable, or delete doctors.
        </p>

        <hr>

        <!-- Doctor Table -->
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Doctor Name</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th width="220px">Actions</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    DoctorDAO dao = new DoctorDAO();
                    List<Doctor> doctors = dao.getAllDoctors();

                    for(Doctor d : doctors){
                %>

                    <tr>
                        <td><%=d.getDoctorId()%></td>

                        <td>
                            <i class="fa fa-user-doctor text-success"></i>
                            <%=d.getName()%>
                        </td>

                        <td><%=d.getEmail()%></td>

                        <!-- Status Badge -->
                        <td>
                            <% if(d.getStatus().equals("ACTIVE")) { %>
                                <span class="badge badge-success px-3 py-2">
                                    ACTIVE
                                </span>
                            <% } else { %>
                                <span class="badge badge-danger px-3 py-2">
                                    INACTIVE
                                </span>
                            <% } %>
                        </td>

                        <!-- Action Buttons -->
                        <td>

                            <!-- Toggle Status -->
                            <a href="DoctorStatusServlet?id=<%=d.getDoctorId()%>&status=<%=d.getStatus()%>"
                               class="btn btn-warning btn-sm btn-custom">

                                <i class="fa fa-toggle-on"></i> Toggle
                            </a>

                            <!-- Delete Doctor -->
                            <a href="DeleteDoctorServlet?id=<%=d.getDoctorId()%>"
                               class="btn btn-danger btn-sm btn-custom"
                               onclick="return confirm('Are you sure you want to delete this doctor?');">

                                <i class="fa fa-trash"></i> Delete
                            </a>

                        </td>
                    </tr>

                <%
                    }
                %>
                </tbody>

            </table>
        </div>

    </div>

</div>

</body>
</html>
