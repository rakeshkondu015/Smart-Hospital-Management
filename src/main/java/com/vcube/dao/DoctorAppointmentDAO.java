package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.Appointment;
import com.vcube.utility.DBConnection;

public class DoctorAppointmentDAO {
	
	    public List<Appointment> getAppointments(int doctorId) {

	        List<Appointment> list = new ArrayList<>();

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps =
	                con.prepareStatement("SELECT * FROM appointment WHERE doctor_id=?");

	            ps.setInt(1, doctorId);
	            ResultSet rs = ps.executeQuery();

	            while (rs.next()) {
	                Appointment a = new Appointment();
	                a.setAppointmentId(rs.getInt("appointment_id"));
	                a.setPatientId(rs.getInt("patient_id"));
	                a.setSlotId(rs.getInt("slot_id"));
	                a.setAppointmentStatus(rs.getString("appointment_status"));
	                a.setBookingDate(rs.getString("booking_date"));
	                list.add(a);
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return list;
	    }

	    public void updateStatus(int appointmentId, String status) {

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps =
	                con.prepareStatement(
	                  "UPDATE appointment SET appointment_status=? WHERE appointment_id=?");

	            ps.setString(1, status);
	            ps.setInt(2, appointmentId);
	            ps.executeUpdate();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    
	    public ResultSet getAppointmentsDetailed(int doctorId) {

	        try {
	            Connection con = DBConnection.getConnection();

	            PreparedStatement ps = con.prepareStatement(
	                "SELECT a.appointment_id, a.appointment_status, " +
	                "p.name AS patient_name, " +
	                "s.slot_date, s.start_time, s.end_time " +
	                "FROM appointment a " +
	                "JOIN patient p ON a.patient_id = p.patient_id " +
	                "JOIN slot s ON a.slot_id = s.slot_id " +
	                "WHERE a.doctor_id=?"
	            );

	            ps.setInt(1, doctorId);
	            return ps.executeQuery();

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return null;
	    }

	}

	


