package com.pojo;

public class User {
	int id;
	String name, pass, email, dept, mob_no;

	public User(int id, String name, String email, String dept, String mob_no) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.dept = dept;
		this.mob_no = mob_no;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPass() {
		return pass;
	}
	public void setPass(String pass) {
		this.pass = pass;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getDept() {
		return dept;
	}
	public void setDept(String dept) {
		this.dept = dept;
	}
	public String getMob_no() {
		return mob_no;
	}
	public void setMob_no(String mob_no) {
		this.mob_no = mob_no;
	}
	public int getId() {
		return id;
	}
	
}
