package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBAdapter;
import com.pojo.User;

public class UserDAO {
	private static final String SHOW_USER = "select uid,uname,uemail,udept,umob from user";

	public List<User> searchAllUsers(String searchName) {
		List<User> userList = new ArrayList<>();
		try (Connection conn = new DBAdapter().getConnet();
				PreparedStatement pst = conn.prepareStatement(
						"select uid,uname,uemail,udept,umob from user where uname like '%" + searchName + "%'");) {

			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("uid");
				String name = rs.getString("uname");
				String email = rs.getString("uemail");
				String dept = rs.getString("udept");
				String mob = rs.getString("umob");
				userList.add(new User(id, name, email, dept, mob));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return userList;
	}

	public List<User> showAllUsers() {
		// TODO Auto-generated method stub
		List<User> userList = new ArrayList<>();
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(SHOW_USER);) {
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				int id = rs.getInt("uid");
				String name = rs.getString("uname");
				String email = rs.getString("uemail");
				String dept = rs.getString("udept");
				String mob = rs.getString("umob");
				userList.add(new User(id, name, email, dept, mob));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return userList;
	}

	public boolean validateUser(String name, String pass) {
		int cnt = 0;
		String QUERY = "select uid from user where uname=? and upass=?";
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

	public int getUserId(String name) {
		String QUERY = "select uid from user where uname=?";
		int id = 0;
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			pst.setString(1, name);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				id = rs.getInt("uid");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return id;
	}

	public void addNewUser(String name, String mail, String pass, String dpt, String mob) throws SQLException {
		String QUERY = "INSERT INTO `user`(`uname`, `upass`, `uemail`, `udept`, `umob`) VALUES (?,?,?,?,?)";
		try (Connection conn = new DBAdapter().getConnet(); 
				PreparedStatement pst = conn.prepareStatement(QUERY);) {
		pst.setString(1, name);
		pst.setString(2, pass);
		pst.setString(3, mail);
		pst.setString(4, dpt);
		pst.setString(5, mob);
		
		pst.executeUpdate();
			
		} 
		
	}
}
