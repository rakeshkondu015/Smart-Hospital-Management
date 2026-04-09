package com.vcube.model;

public class Doctor {

	private int doctorId;
	private String name;
	private String email;
	private String password;
	private String specialization;
	private int departmentId;
	private String status;

	public Doctor() {
	}

	public Doctor(int doctorId, String name, String email, String password, String specialization, int departmentId,
			String status) {
		super();
		this.doctorId = doctorId;
		this.name = name;
		this.email = email;
		this.password = password;
		this.specialization = specialization;
		this.departmentId = departmentId;
		this.status = status;
	}

	public int getDoctorId() {
		return doctorId;
	}

	public void setDoctorId(int doctorId) {
		this.doctorId = doctorId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getSpecialization() {
		return specialization;
	}

	public void setSpecialization(String specialization) {
		this.specialization = specialization;
	}

	public int getDepartmentId() {
		return departmentId;
	}

	public void setDepartmentId(int departmentId) {
		this.departmentId = departmentId;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}
