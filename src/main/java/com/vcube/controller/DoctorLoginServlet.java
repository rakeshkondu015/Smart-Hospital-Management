package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.DoctorLoginDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DoctorLoginServlet")

public class DoctorLoginServlet extends HttpServlet {
     protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException ,IOException{
    	 
    	 String email = req.getParameter("email");
    	 String password = req.getParameter("password");
    	 
    	 int doctorId = new DoctorLoginDAO().login(email, password);
    	 
    	 if(doctorId > 0) {
    		 HttpSession session = req.getSession();
    		 
    		 session.setAttribute("doctorId", doctorId);
    		 res.sendRedirect("doctorDashboard.jsp");
    	 }else {
    		 req.setAttribute("msg", "Invalid Credentials");
    		 req.getRequestDispatcher("doctorLogin.jsp").forward(req, res);
    	 }
     }
}
