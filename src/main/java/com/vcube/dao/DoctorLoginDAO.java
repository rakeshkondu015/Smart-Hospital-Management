package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.vcube.utility.DBConnection;

public class DoctorLoginDAO {
	
	    public int login(String email, String password) {

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps =
	                con.prepareStatement(
	                  "SELECT doctor_id FROM doctor WHERE email=? AND password=? AND status='ACTIVE'");

	            ps.setString(1, email);
	            ps.setString(2, password);

	            ResultSet rs = ps.executeQuery();
	            if (rs.next()) {
	                return rs.getInt("doctor_id");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return 0;
	    }
	}


   

