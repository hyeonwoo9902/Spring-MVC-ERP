package vo;

import java.util.Date;

public class SalesVO {

	private Date sales_date;
	
	private int sales_price;
	
	private int expected_price;
	
	public int getExpected_price() {
		return expected_price;
	}

	public void setExpected_price(int expected_price) {
		this.expected_price = expected_price;
	}

	private double achievement_rate;//달성률
	


	public double getAchievement_rate() {
		return achievement_rate;
	}

	public void setAchievement_rate(double achievement_rate) {
		this.achievement_rate = achievement_rate;
	}

	public int getSales_price() {
		return sales_price;
	}

	public void setSales_price(int sales_price) {
		this.sales_price = sales_price;
	}

	private String user_id , sales_id;
	
	
	private String user_name;
	
	
	private String business_name;

	public String getUser_name() {
		return user_name;
	}

	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}

	public String getBusiness_name() {
		return business_name;
	}

	public void setBusiness_name(String business_name) {
		this.business_name = business_name;
	}

	public Date getSales_date() {
		return sales_date;
	}

	public void setSales_date(Date sales_date) {
		this.sales_date = sales_date;
	}

	public String getUser_id() {
		return user_id;
	}

	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}

	public String getSales_id() {
		return sales_id;
	}

	public void setSales_id(String sales_id) {
		this.sales_id = sales_id;
	}
	
}
