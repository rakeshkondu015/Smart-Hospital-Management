package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.vcube.utility.DBConnection;

public class AppointmentDAO {
	
	 public ResultSet getAllAppointments() throws Exception {
	        Connection con = DBConnection.getConnection();
	        return con.prepareStatement("SELECT * FROM appointment").executeQuery();
	    }
	 
	 public ResultSet getAllAppointmentsDetailed() {

		    try {
		        Connection con = DBConnection.getConnection();

		        PreparedStatement ps = con.prepareStatement(
		            "SELECT a.appointment_id, a.appointment_status, a.booking_date, " +
		            "p.name AS patient_name, " +
		            "d.name AS doctor_name " +
		            "FROM appointment a " +
		            "JOIN patient p ON a.patient_id = p.patient_id " +
		            "JOIN doctor d ON a.doctor_id = d.doctor_id " +
		            "ORDER BY a.booking_date DESC"
		        );

		        return ps.executeQuery();

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return null;
		}


}
