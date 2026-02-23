package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.PatientAppointmentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // Patient must be logged in
        if (session.getAttribute("patientId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int patientId = (int) session.getAttribute("patientId");

        int doctorId = Integer.parseInt(req.getParameter("doctorId"));
        int slotId = Integer.parseInt(req.getParameter("slotId"));

        PatientAppointmentDAO dao = new PatientAppointmentDAO();

        boolean status = dao.bookAppointment(patientId, doctorId, slotId);

        if (status) {
            res.sendRedirect("myAppointments.jsp");
        } else {
            res.sendRedirect("bookAppointment.jsp?msg=Slot Already Booked");
        }
    }
}
