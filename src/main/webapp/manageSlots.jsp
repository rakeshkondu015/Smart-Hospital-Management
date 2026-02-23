<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vcube.dao.SlotDAO,com.vcube.model.Slot,java.util.*" %>

<%
if(session.getAttribute("doctorId")==null){
    response.sendRedirect("doctorLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Slots | Doctor Panel</title>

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

        .badge {
            padding: 8px 12px;
            font-size: 13px;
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
                <i class="fa-solid fa-clock text-success"></i>
                Manage Availability Slots
            </h3>

            <a href="doctorDashboard.jsp" class="btn btn-secondary">
                <i class="fa fa-arrow-left"></i> Back
            </a>
        </div>

        <p class="text-muted">
            Add your available time slots for patient bookings.
        </p>

        <hr>

        <!-- Add Slot Form -->
        <form action="AddSlotServlet" method="post">

            <div class="row">

                <!-- Date -->
                <div class="col-md-3 form-group">
                    <label><i class="fa fa-calendar"></i> Slot Date</label>
                    <input type="date"
                           name="slotDate"
                           class="form-control"
                           required>
                </div>

                <!-- Start Time -->
                <div class="col-md-3 form-group">
                    <label><i class="fa fa-hourglass-start"></i> Start Time</label>
                    <input type="time"
                           name="startTime"
                           class="form-control"
                           required>
                </div>

                <!-- End Time -->
                <div class="col-md-3 form-group">
                    <label><i class="fa fa-hourglass-end"></i> End Time</label>
                    <input type="time"
                           name="endTime"
                           class="form-control"
                           required>
                </div>

                <!-- Button -->
                <div class="col-md-3 form-group mt-4">
                    <button type="submit"
                            class="btn btn-success btn-block">
                        <i class="fa fa-plus"></i> Add Slot
                    </button>
                </div>

            </div>

        </form>

        <hr>

        <!-- Slot Table -->
        <h4 class="mb-3">
            <i class="fa fa-list"></i> Your Slots
        </h4>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">

                <thead class="thead-dark">
                    <tr>
                        <th>Date</th>
                        <th>Start Time</th>
                        <th>End Time</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    int doctorId = (int) session.getAttribute("doctorId");

                    SlotDAO dao = new SlotDAO();
                    List<Slot> slots = dao.getSlotsByDoctor(doctorId);

                    for(Slot s : slots){
                        String status = s.getAvailability();
                %>

                    <tr>
                        <td><%=s.getSlotDate()%></td>
                        <td><%=s.getStartTime()%></td>
                        <td><%=s.getEndTime()%></td>

                        <!-- Status Badge -->
                        <td>
                            <% if(status.equals("AVAILABLE")) { %>
                                <span class="badge badge-success">
                                    AVAILABLE
                                </span>
                            <% } else { %>
                                <span class="badge badge-danger">
                                    BOOKED
                                </span>
                            <% } %>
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
