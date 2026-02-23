<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.DepartmentDAO,com.vcube.model.Department,java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Doctor | Admin Panel</title>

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

        .form-control {
            border-radius: 10px;
        }

        .btn-custom {
            border-radius: 25px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container mt-5 col-md-8">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="text-center mb-4">
            <i class="fa-solid fa-user-doctor fa-3x text-primary"></i>
            <h2 class="mt-2 font-weight-bold">Add New Doctor</h2>
            <p class="text-muted">Admin can register doctors into the hospital system</p>
        </div>

        <hr>

        <!-- Form -->
        <form action="AddDoctorServlet" method="post">

            <div class="row">

                <!-- Doctor Name -->
                <div class="col-md-6 form-group">
                    <label><i class="fa fa-user"></i> Doctor Name</label>
                    <input type="text"
                           name="name"
                           class="form-control"
                           placeholder="Enter Doctor Name"
                           required>
                </div>

                <!-- Email -->
                <div class="col-md-6 form-group">
                    <label><i class="fa fa-envelope"></i> Email</label>
                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="Enter Email"
                           required>
                </div>

                <!-- Password -->
                <div class="col-md-6 form-group">
                    <label><i class="fa fa-lock"></i> Password</label>
                    <input type="password"
                           name="password"
                           class="form-control"
                           placeholder="Enter Password"
                           required>
                </div>

                <!-- Specialization -->
                <div class="col-md-6 form-group">
                    <label><i class="fa fa-stethoscope"></i> Specialization</label>
                    <input type="text"
                           name="specialization"
                           class="form-control"
                           placeholder="Eg: Cardiologist"
                           required>
                </div>

                <!-- Department Dropdown -->
                <div class="col-md-12 form-group">
                    <label><i class="fa fa-building"></i> Select Department</label>

                    <select name="departmentId"
                            class="form-control"
                            required>

                        <option value="">-- Select Department --</option>

                        <%
                            DepartmentDAO dao = new DepartmentDAO();
                            List<Department> deptList = dao.getAllDepartments();

                            for(Department d : deptList){
                        %>

                        <option value="<%=d.getDepartmentId()%>">
                            <%=d.getDepartmentName()%>
                        </option>

                        <%
                            }
                        %>

                    </select>
                </div>

            </div>

            <!-- Buttons -->
            <div class="row mt-3">

                <div class="col-md-6">
                    <button type="submit"
                            class="btn btn-primary btn-block btn-custom">
                        <i class="fa fa-save"></i> Save Doctor
                    </button>
                </div>

                <div class="col-md-6">
                    <a href="adminDashboard.jsp"
                       class="btn btn-secondary btn-block btn-custom">
                        <i class="fa fa-arrow-left"></i> Back
                    </a>
                </div>

            </div>

        </form>

    </div>

</div>

</body>
</html>
