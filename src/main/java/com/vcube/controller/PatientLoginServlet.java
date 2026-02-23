package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.PatientDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PatientLoginServlet")
public class PatientLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        int patientId = new PatientDAO().loginPatient(email, password);

        if (patientId > 0) {
            HttpSession session = req.getSession();
            session.setAttribute("patientId", patientId);

            res.sendRedirect("patientDashboard.jsp");
        } else {
            req.setAttribute("msg", "Invalid Email or Password");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }
}
