package com.model;

public class Restaurant {
    private int id;
    private String name;
    private String description;
    private String address;
    private int etaMinutes;
    private double rating;
    private String imagePath;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public int getEtaMinutes() {
		return etaMinutes;
	}
	public void setEtaMinutes(int etaMinutes) {
		this.etaMinutes = etaMinutes;
	}
	public double getRating() {
		return rating;
	}
	public void setRating(double rating) {
		this.rating = rating;
	}
	public String getImagePath() {
		return imagePath;
	}
	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

    
}
