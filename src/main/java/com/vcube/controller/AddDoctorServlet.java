package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.DoctorDAO;
import com.vcube.model.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddDoctorServlet")
public class AddDoctorServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Doctor d = new Doctor();
        d.setName(req.getParameter("name"));
        d.setEmail(req.getParameter("email"));
        d.setPassword(req.getParameter("password"));
        d.setSpecialization(req.getParameter("specialization"));
        d.setDepartmentId(Integer.parseInt(req.getParameter("departmentId")));

        new DoctorDAO().addDoctor(d);
        res.sendRedirect("viewDoctors.jsp");
    }
	
	

}
