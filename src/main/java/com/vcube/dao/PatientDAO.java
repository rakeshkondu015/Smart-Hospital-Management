package com.vcube.dao;



import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.vcube.model.Patient;
import com.vcube.utility.DBConnection;

public class PatientDAO {

    
    public boolean registerPatient(Patient p) {

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO patient(name,email,password,phone,gender,age) VALUES(?,?,?,?,?,?)"
            );

            ps.setString(1, p.getName());
            ps.setString(2, p.getEmail());
            ps.setString(3, p.getPassword());
            ps.setString(4, p.getPhone());
            ps.setString(5, p.getGender());
            ps.setInt(6, p.getAge());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ✅ Login Patient
    public int loginPatient(String email, String password) {

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT patient_id FROM patient WHERE email=? AND password=?"
            );

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("patient_id");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }
}

