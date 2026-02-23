package com.vcube.dao;



import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.Appointment;
import com.vcube.utility.DBConnection;

public class PatientAppointmentDAO {

    // ✅ Book Appointment
    public boolean bookAppointment(int patientId, int doctorId, int slotId) {

        try {
            Connection con = DBConnection.getConnection();

            // Check slot availability first
            PreparedStatement check = con.prepareStatement(
                "SELECT availability FROM slot WHERE slot_id=?"
            );
            check.setInt(1, slotId);

            ResultSet rs = check.executeQuery();

            if (rs.next() && rs.getString("availability").equals("BOOKED")) {
                return false; // Slot already booked
            }

            // Insert appointment
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO appointment(patient_id,doctor_id,slot_id,appointment_status) VALUES(?,?,?,?)"
            );

            ps.setInt(1, patientId);
            ps.setInt(2, doctorId);
            ps.setInt(3, slotId);
            ps.setString(4, "PENDING");

            ps.executeUpdate();

            // Update slot availability
            PreparedStatement updateSlot = con.prepareStatement(
                "UPDATE slot SET availability='BOOKED' WHERE slot_id=?"
            );
            updateSlot.setInt(1, slotId);
            updateSlot.executeUpdate();

            return true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ✅ View Appointment History
    public List<Appointment> getAppointmentsByPatient(int patientId) {

        List<Appointment> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM appointment WHERE patient_id=?"
            );

            ps.setInt(1, patientId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Appointment a = new Appointment();

                a.setAppointmentId(rs.getInt("appointment_id"));
                a.setDoctorId(rs.getInt("doctor_id"));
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

    // ✅ Cancel Appointment
    public void cancelAppointment(int appointmentId) {

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE appointment SET appointment_status='CANCELLED' WHERE appointment_id=?"
            );
            ps.setInt(1, appointmentId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public ResultSet getAppointmentDetails(int patientId) {

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT a.appointment_id, a.appointment_status, a.booking_date, " +
                "d.name AS doctor_name, " +
                "s.slot_date, s.start_time, s.end_time " +
                "FROM appointment a " +
                "JOIN doctor d ON a.doctor_id = d.doctor_id " +
                "JOIN slot s ON a.slot_id = s.slot_id " +
                "WHERE a.patient_id=?"
            );

            ps.setInt(1, patientId);
            return ps.executeQuery();

        } catch(Exception e){
            e.printStackTrace();
        }

        return null;
    }

}
