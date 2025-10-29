package com.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBAdapter;
import com.pojo.Maintenance;

public class MaintenanceDAO {

	public void setValues(int uid, String pid, String rep) throws SQLException {
		// TODO Auto-generated method stub
		String QUERY = "";
		boolean f = checkProd(uid, pid);
		if (f)
			QUERY = "update maintenance set report=? where uid=? and pid=?";
		else
			QUERY = "INSERT INTO maintenance(uid,pid,report) VALUES (?,?,?)";
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			if (f) {
				pst.setString(1, rep);
				pst.setInt(2, uid);
				pst.setString(3, pid);
			} else {

				pst.setInt(1, uid);
				pst.setString(2, pid);
				pst.setString(3, rep);
			}
			pst.executeUpdate();
		}
	}

	public boolean checkProd(int uid, String pid) throws SQLException {
		String QUERY = "select * from maintenance where uid=? and pid=? and prod_fix is NULL";
		int cnt = 0;
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setInt(1, uid);
			pst.setString(2, pid);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				cnt = cnt + 1;
			}
		}
		if (cnt == 0)
			return false;
		return true;
	}

	public void maintenenceDone(String pid) {
		// TODO Auto-generated method stub
		Date date = Date.valueOf(LocalDate.now());
		String QUERY = "update maintenance set prod_fix=? where pid=?";
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setDate(1, date);
			pst.setString(2, pid);
			pst.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
			}
	}

	public void selectedToMaintain(String pid, int aid) {
		Date date = Date.valueOf(LocalDate.now());
		String QUERY = "update maintenance set aid=?,prod_acc=? where pid=?";
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setInt(1, aid);
			pst.setDate(2, date);
			pst.setString(3, pid);
			pst.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
			}

	}

	
	
}