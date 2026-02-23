<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.vcube.dao.DoctorSearchDAO,com.vcube.dao.SlotDAO1" %>
<%@ page import="com.vcube.model.Doctor,com.vcube.model.Slot,java.util.*" %>

<%
if(session.getAttribute("patientId")==null){
    response.sendRedirect("login.jsp");
}

DoctorSearchDAO doctorDAO = new DoctorSearchDAO();
List<Doctor> doctors = doctorDAO.getAllDoctors();

String doctorParam = request.getParameter("doctorId");
int doctorId = (doctorParam != null) ? Integer.parseInt(doctorParam) : 0;

SlotDAO1 slotDAO = new SlotDAO1();
List<Slot> slots = (doctorId > 0) ? slotDAO.getAvailableSlots(doctorId) : new ArrayList<>();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment | Patient Portal</title>

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Font Awesome Icons -->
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

<div class="container mt-5 col-md-7">

    <div class="card shadow-lg p-4">

        <!-- Header -->
        <div class="text-center mb-4">
            <i class="fa-solid fa-calendar-plus fa-3x text-success"></i>
            <h2 class="mt-2 font-weight-bold">Book Appointment</h2>
            <p class="text-muted">
                Choose doctor and available slot for booking
            </p>
        </div>

        <hr>

        <!-- Doctor Selection -->
        <form method="get" action="bookAppointment.jsp">

            <div class="form-group">
                <label>
                    <i class="fa fa-user-doctor text-primary"></i>
                    Select Doctor
                </label>

                <select name="doctorId"
                        class="form-control"
                        required
                        onchange="this.form.submit()">

                    <option value="">-- Choose Doctor --</option>

                    <% for(Doctor d : doctors){ %>
                        <option value="<%=d.getDoctorId()%>"
                            <%= (doctorId == d.getDoctorId()) ? "selected" : "" %>>
                            <%=d.getName()%>
                        </option>
                    <% } %>

                </select>
            </div>

        </form>

        <!-- Slot Booking Form -->
        <% if(doctorId > 0){ %>

        <form action="BookAppointmentServlet" method="post">

            <input type="hidden" name="doctorId" value="<%=doctorId%>">

            <div class="form-group">
                <label>
                    <i class="fa fa-clock text-success"></i>
                    Select Available Slot
                </label>

                <select name="slotId"
                        class="form-control"
                        required>

                    <option value="">-- Choose Slot --</option>

                    <% for(Slot s : slots){ %>
                        <option value="<%=s.getSlotId()%>">
                            <%=s.getSlotDate()%>
                            | <%=s.getStartTime()%> - <%=s.getEndTime()%>
                        </option>
                    <% } %>

                </select>
            </div>

            <!-- Confirm Button -->
            <button type="submit"
                    class="btn btn-success btn-block btn-custom">
                <i class="fa fa-check-circle"></i> Confirm Booking
            </button>

        </form>

        <% } %>

        <!-- Back Button -->
        <a href="patientDashboard.jsp"
           class="btn btn-secondary btn-block btn-custom mt-3">
            <i class="fa fa-arrow-left"></i> Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
