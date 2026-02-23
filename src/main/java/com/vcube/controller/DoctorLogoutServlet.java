package com.vcube.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DoctorLogoutServlet")
public class DoctorLogoutServlet {
   
	 protected void doGet(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        req.getSession().invalidate();
	        res.sendRedirect("doctorLogin.jsp");
	    }
	
}
