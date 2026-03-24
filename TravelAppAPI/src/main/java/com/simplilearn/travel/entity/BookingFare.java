package com.simplilearn.travel.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class BookingFare {

	@Id
	private int id;
	private double fare;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public double getFare() {
		return fare;
	}
	public void setFare(double fare) {
		this.fare = fare;
	}

	
}
