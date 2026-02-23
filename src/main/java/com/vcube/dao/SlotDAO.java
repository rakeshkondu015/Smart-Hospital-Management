package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.Slot;
import com.vcube.utility.DBConnection;

public class SlotDAO {
	
	    public boolean addSlot(Slot s) {

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(
	                "INSERT INTO slot(doctor_id,slot_date,start_time,end_time,availability) VALUES(?,?,?,?,?)");

	            ps.setInt(1, s.getDoctorId());
	            ps.setString(2, s.getSlotDate());
	            ps.setString(3, s.getStartTime());
	            ps.setString(4, s.getEndTime());
	            ps.setString(5, "AVAILABLE");

	            return ps.executeUpdate() > 0;
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return false;
	    }

	    public List<Slot> getSlotsByDoctor(int doctorId) {

	        List<Slot> list = new ArrayList<>();

	        try {
	            Connection con = DBConnection.getConnection();
	            PreparedStatement ps =
	                con.prepareStatement("SELECT * FROM slot WHERE doctor_id=?");

	            ps.setInt(1, doctorId);
	            ResultSet rs = ps.executeQuery();

	            while (rs.next()) {
	                Slot s = new Slot();
	                s.setSlotId(rs.getInt("slot_id"));
	                s.setSlotDate(rs.getString("slot_date"));
	                s.setStartTime(rs.getString("start_time"));
	                s.setEndTime(rs.getString("end_time"));
	                s.setAvailability(rs.getString("availability"));
	                list.add(s);
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return list;
	    }
	


}
