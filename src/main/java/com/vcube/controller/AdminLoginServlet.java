package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.AdminDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        AdminDAO dao = new AdminDAO();
        if (dao.login(req.getParameter("username"), req.getParameter("password"))) {
            req.getSession().setAttribute("admin", "admin");
            res.sendRedirect("adminDashboard.jsp");
        } else {
            req.setAttribute("msg", "Invalid Login");
            req.getRequestDispatcher("adminLogin.jsp").forward(req, res);
        }
    }
	
	
	
}
