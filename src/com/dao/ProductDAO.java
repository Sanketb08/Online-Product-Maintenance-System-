package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBAdapter;
import com.pojo.Product;

public class ProductDAO {

	private static final String INSERT_PRODUCT = "insert into product (Product_id,Product_name,Product_desc,Product_mdate) values (?,?,?,?)";

	private static final String DELETE_PRODUCT = "delete from product where Product_id=?";

	public void insertProduct(Product prod) {
		try (Connection conn = new DBAdapter().getConnet();
				PreparedStatement pst = conn.prepareStatement(INSERT_PRODUCT);) {

			pst.setString(1, prod.getId());
			pst.setString(2, prod.getName());
			pst.setString(3, prod.getDesc());
			pst.setDate(4, java.sql.Date.valueOf(prod.getDate()));
			pst.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	public boolean deleteProduct(String id) throws SQLException {
		boolean flag;
		try (Connection conn = new DBAdapter().getConnet();
				PreparedStatement ps = conn.prepareStatement(DELETE_PRODUCT);) {
			ps.setString(1, id);
			flag = ps.executeUpdate() > 0;
		}
		return flag;
	}

	public List<Product> selectAllProducts(int userid) {
		String SELECT_PRODUCTS = "";
		switch (userid) {
		case 0:
			SELECT_PRODUCTS = "select Product_id,Product_name,Product_desc,Product_mdate from product";
			break;
		case -1:
			SELECT_PRODUCTS = "select Product_id,Product_name,Product_desc,Product_mdate from product where user_id is NULL";
			break;
		default:
			SELECT_PRODUCTS = "select Product_id,Product_name,Product_desc,Product_mdate from product where user_id ="
					+ userid;
			break;
		}
		List<Product> prod = new ArrayList<>();
		try (Connection conn = new DBAdapter().getConnet();
				PreparedStatement pst = conn.prepareStatement(SELECT_PRODUCTS);) {
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				String id = rs.getString("Product_id");
				String name = rs.getString("Product_name");
				String desc = rs.getString("Product_desc");
				LocalDate date = rs.getDate("Product_mdate").toLocalDate();
				prod.add(new Product(id, name, desc, date));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return prod;

	}

	public void updateProduct(int uid, String pid, boolean b) throws SQLException {
		// TODO Auto-generated method stub
		String QUERY = "";
		if (b)
			QUERY = "update product set user_id =? where Product_id=?";
		else
			QUERY = "update product set user_id=NULL where Product_id=?";
		try (Connection conn = new DBAdapter().getConnet(); PreparedStatement pst = conn.prepareStatement(QUERY);) {
			if (b) {
				pst.setInt(1, uid);
				pst.setString(2, pid);
			} else
				pst.setString(1, pid);
			pst.executeUpdate();
			System.out.print("HelloUpdate");
		}
	}

}
