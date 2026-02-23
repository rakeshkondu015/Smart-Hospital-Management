package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.SlotDAO;
import com.vcube.model.Slot;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/AddSlotServlet")
public class AddSlotServlet extends HttpServlet{
	 protected void doPost(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        HttpSession session = req.getSession();
	        int doctorId = (int) session.getAttribute("doctorId");

	        Slot s = new Slot();
	        s.setDoctorId(doctorId);
	        s.setSlotDate(req.getParameter("slotDate"));
	        s.setStartTime(req.getParameter("startTime"));
	        s.setEndTime(req.getParameter("endTime"));

	        new SlotDAO().addSlot(s);
	        res.sendRedirect("manageSlots.jsp");
	    }
}
