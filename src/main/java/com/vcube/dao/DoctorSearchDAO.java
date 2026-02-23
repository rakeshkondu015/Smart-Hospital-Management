package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.Doctor;
import com.vcube.utility.DBConnection;

public class DoctorSearchDAO {
	
	public List<Doctor> getAllDoctors() {

	    List<Doctor> list = new ArrayList<>();

	    try {
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps =
	            con.prepareStatement("SELECT * FROM doctor WHERE status='ACTIVE'");

	        ResultSet rs = ps.executeQuery();

	        while(rs.next()){
	            Doctor d = new Doctor();
	            d.setDoctorId(rs.getInt("doctor_id"));
	            d.setName(rs.getString("name"));
	            list.add(d);
	        }

	    } catch(Exception e){
	        e.printStackTrace();
	    }

	    return list;
	}

	

}
