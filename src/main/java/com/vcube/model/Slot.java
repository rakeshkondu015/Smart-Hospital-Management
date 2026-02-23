package com.vcube.model;

public class Slot {
	
	private int slotId;
	private int doctorId;
	private String slotDate; // yyy-mm-dd
	private String startTime; // HH:mm
	private String endTime;  // HH :mm
	private String availability;
	
	public Slot() {
		
	}
	
	public Slot(int slotId, int doctorId, String slotDate, String startTime, String endTime, String availability) {
		super();
		this.slotId = slotId;
		this.doctorId = doctorId;
		this.slotDate = slotDate;
		this.startTime = startTime;
		this.endTime = endTime;
		this.availability = availability;
	}
	public int getSlotId() {
		return slotId;
	}
	public void setSlotId(int slotId) {
		this.slotId = slotId;
	}
	public int getDoctorId() {
		return doctorId;
	}
	public void setDoctorId(int doctorId) {
		this.doctorId = doctorId;
	}
	public String getSlotDate() {
		return slotDate;
	}
	public void setSlotDate(String slotDate) {
		this.slotDate = slotDate;
	}
	public String getStartTime() {
		return startTime;
	}
	public void setStartTime(String startTime) {
		this.startTime = startTime;
	}
	public String getEndTime() {
		return endTime;
	}
	public void setEndTime(String endTime) {
		this.endTime = endTime;
	}
	public String getAvailability() {
		return availability;
	}
	public void setAvailability(String availability) {
		this.availability = availability;
	}
	
	
	
	

}

