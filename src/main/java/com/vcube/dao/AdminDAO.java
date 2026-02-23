package com.vcube.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.vcube.utility.DBConnection;


public class AdminDAO {

    public boolean login(String username, String password) {

        try {
        	
            Connection con = DBConnection.getConnection();
           
            PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE username=? AND password=?");

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}

