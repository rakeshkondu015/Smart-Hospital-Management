package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.PatientDAO;
import com.vcube.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PatientRegisterServlet")
public class PatientRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Patient p = new Patient();

        p.setName(req.getParameter("name"));
        p.setEmail(req.getParameter("email"));
        p.setPassword(req.getParameter("password"));
        p.setPhone(req.getParameter("phone"));
        p.setGender(req.getParameter("gender"));
        p.setAge(Integer.parseInt(req.getParameter("age")));

        new PatientDAO().registerPatient(p);

        res.sendRedirect("login.jsp");
    }
}

