package com.vcube.model;

public class Appointment {
	private int appointmentId;
	private int patientId;
	private int doctorId;
	private int slotId;
	private String appointmentStatus;
	private String bookingDate;
	
	
	
	public Appointment() {
		
	}
	
	
	public Appointment(int appointmentId, int patientId, int doctorId, int slotId, String appointmentStatus,
			String bookingDate) {
		super();
		this.appointmentId = appointmentId;
		this.patientId = patientId;
		this.doctorId = doctorId;
		this.slotId = slotId;
		this.appointmentStatus = appointmentStatus;
		this.bookingDate = bookingDate;
	}
	public int getAppointmentId() {
		return appointmentId;
	}
	public void setAppointmentId(int appointmentId) {
		this.appointmentId = appointmentId;
	}
	public int getPatientId() {
		return patientId;
	}
	public void setPatientId(int patientId) {
		this.patientId = patientId;
	}
	public int getDoctorId() {
		return doctorId;
	}
	public void setDoctorId(int doctorId) {
		this.doctorId = doctorId;
	}
	public int getSlotId() {
		return slotId;
	}
	public void setSlotId(int slotId) {
		this.slotId = slotId;
	}
	public String getAppointmentStatus() {
		return appointmentStatus;
	}
	public void setAppointmentStatus(String appointmentStatus) {
		this.appointmentStatus = appointmentStatus;
	}
	public String getBookingDate() {
		return bookingDate;
	}
	public void setBookingDate(String bookingDate) {
		this.bookingDate = bookingDate;
	}
	
	
	
}
