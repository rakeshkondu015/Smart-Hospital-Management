package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.Slot;
import com.vcube.utility.DBConnection;

public class SlotDAO1 {
	
	public List<Slot> getAvailableSlots(int doctorId) {

	    List<Slot> list = new ArrayList<>();

	    try {
	        Connection con = DBConnection.getConnection();

	        PreparedStatement ps =
	            con.prepareStatement(
	              "SELECT * FROM slot WHERE doctor_id=? AND availability='AVAILABLE'");

	        ps.setInt(1, doctorId);

	        ResultSet rs = ps.executeQuery();

	        while(rs.next()){
	            Slot s = new Slot();
	            s.setSlotId(rs.getInt("slot_id"));
	            s.setSlotDate(rs.getString("slot_date"));
	            s.setStartTime(rs.getString("start_time"));
	            s.setEndTime(rs.getString("end_time"));
	            list.add(s);
	        }

	    } catch(Exception e){
	        e.printStackTrace();
	    }

	    return list;
	}


}
