<%@ page import="com.vcube.dao.PatientAppointmentDAO,java.sql.*" %>

<%
if(session.getAttribute("patientId")==null){
    response.sendRedirect("login.jsp");
}

int pid = (int) session.getAttribute("patientId");
PatientAppointmentDAO dao = new PatientAppointmentDAO();
ResultSet rs = dao.getAppointmentDetails(pid);
%>

<!DOCTYPE html>
<html>
<head>
<title>My Appointments</title>

<link rel="stylesheet"
      href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h3 class="text-center mb-4"> My Appointment History</h3>

    <table class="table table-bordered table-striped shadow">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Doctor</th>
                <th>Slot Date</th>
                <th>Time</th>
                <th>Status</th>
                <th>Booked On</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <% while(rs.next()){ %>
            <tr>
                <td><%=rs.getInt("appointment_id")%></td>
                <td><%=rs.getString("doctor_name")%></td>
                <td><%=rs.getString("slot_date")%></td>
                <td>
                    <%=rs.getString("start_time")%> - <%=rs.getString("end_time")%>
                </td>
                <td><%=rs.getString("appointment_status")%></td>
                <td><%=rs.getString("booking_date")%></td>

                <td>
                    <a href="CancelAppointmentServlet?id=<%=rs.getInt("appointment_id")%>"
                       class="btn btn-danger btn-sm">
                        Cancel
                    </a>
                </td>
            </tr>
        <% } %>
        </tbody>

    </table>

    <a href="patientDashboard.jsp" class="btn btn-secondary">
        Back to Dashboard
    </a>

</div>

</body>
</html>
