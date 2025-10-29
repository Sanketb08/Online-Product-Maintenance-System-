package com.dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Connection;
import com.connection.DBAdapter;
import com.pojo.Admin;

public class AdminDAO {
	private static final String INSERT_PRODUCT = "insert into product (Product_id,Product_name,Product_desc,Product_mdate) values (?,?,?,?)";
	public PreparedStatement pst = null;
	Connection con = null;

	public void insertProduct() {
		con = new DBAdapter().getConnet();
		try {
			pst = con.prepareStatement(INSERT_PRODUCT);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	public boolean validateAdmin(String name, String pass) {
		int cnt = 0;
		String QUERY = "select Admin_name from admin where Admin_name=? and Admin_pass=?";
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setString(1, name);
			pst.setString(2, pass);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				cnt = cnt + 1;
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if (cnt == 0)
			return false;

		return true;
	}

	public int getAdminId(String name) {
		// TODO Auto-generated method stub
		String QUERY = "select Admin_id from admin where Admin_name=?";
		int aid = 0;
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setString(1, name);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				aid = rs.getInt("Admin_id");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return aid;
	}

}
