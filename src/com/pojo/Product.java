package com.pojo;

import java.time.LocalDate;

public class Product {
	String id;
	String name,desc;
	LocalDate date ;
	int uid;
	public Product(String id, String name, String desc, LocalDate date) {
		super();
		this.id = id;
		this.name = name;
		this.desc = desc;
		this.date = date;
	}
	public Product(String id, String name, String desc, LocalDate date, int uid) {
		super();
		this.id = id;
		this.name = name;
		this.desc = desc;
		this.date = date;
		this.uid = uid;
	}
	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDesc() {
		return desc;
	}
	public void setDesc(String desc) {
		this.desc = desc;
	}
	public LocalDate getDate() {
		return date;
	}
	public void setDate(LocalDate date) {
		this.date = date;
	}
	public int getUid() {
		return uid;
	}
	public void setUid(int uid) {
		this.uid = uid;
	}
	
}
