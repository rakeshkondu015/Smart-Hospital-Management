package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.DoctorAppointmentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/AppointmentStatusServlet")
public class AppointmentStatusServlet extends HttpServlet {
  
	   protected void doGet(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        int appointmentId = Integer.parseInt(req.getParameter("id"));
	        String status = req.getParameter("status");

	        new DoctorAppointmentDAO().updateStatus(appointmentId, status);
	        res.sendRedirect("viewDoctorAppointment.jsp");
	    }
	
}
