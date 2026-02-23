package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.DoctorDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/DoctorStatusServlet")
public class DoctorStatusServlet extends HttpServlet{
  
	
	 protected void doGet(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        int id = Integer.parseInt(req.getParameter("id"));
	        String status = req.getParameter("status");

	        String newStatus = status.equals("ACTIVE") ? "INACTIVE" : "ACTIVE";
	        new DoctorDAO().updateStatus(id, newStatus);

	        res.sendRedirect("viewDoctors.jsp");
	    }
	
	
}
