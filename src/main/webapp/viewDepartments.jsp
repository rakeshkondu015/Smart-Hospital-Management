<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.DepartmentDAO,com.vcube.model.Department,java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Departments | Admin Panel</title>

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
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-3">

            <h3 class="font-weight-bold">
                <i class="fa-solid fa-building text-primary"></i>
                Department Management
            </h3>

            <a href="adminDashboard.jsp" class="btn btn-secondary btn-custom">
                <i class="fa fa-arrow-left"></i> Back
            </a>
        </div>

        <p class="text-muted">
            Admin can add and manage all hospital departments.
        </p>

        <hr>

        <!-- Add Department Button -->
        <a href="addDepartment.jsp" class="btn btn-success btn-custom mb-3">
            <i class="fa fa-plus"></i> Add New Department
        </a>

        <!-- Departments Table -->
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

                <thead>
                    <tr>
                        <th width="100px">ID</th>
                        <th>Department Name</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    DepartmentDAO dao = new DepartmentDAO();
                    List<Department> list = dao.getAllDepartments();

                    for(Department d : list){
                %>

                    <tr>
                        <td><%=d.getDepartmentId()%></td>

                        <td>
                            <i class="fa fa-hospital text-success"></i>
                            <%=d.getDepartmentName()%>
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
