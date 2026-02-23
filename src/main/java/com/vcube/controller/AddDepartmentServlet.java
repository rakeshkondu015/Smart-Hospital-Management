package com.vcube.controller;



import java.io.IOException;

import com.vcube.dao.DepartmentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddDepartmentServlet")
public class AddDepartmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String deptName = req.getParameter("departmentName");

        DepartmentDAO dao = new DepartmentDAO();
        dao.addDepartment(deptName);

        res.sendRedirect("viewDepartments.jsp");
    }
}

