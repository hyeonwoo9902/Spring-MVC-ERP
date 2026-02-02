package vo;

public class AccInvenForMaterialVO {
	private String model_id;
	private String accessories_id;
	private int acc_amount;
	private String unit;
	private int acc_safety_amount;
	private Integer acc_tiq_amount;
	private String update_date; // String 또는 java.sql.Timestamp 가능
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public String getAccessories_id() {
		return accessories_id;
	}
	public void setAccessories_id(String accessories_id) {
		this.accessories_id = accessories_id;
	}
	public int getAcc_amount() {
		return acc_amount;
	}
	public void setAcc_amount(int acc_amount) {
		this.acc_amount = acc_amount;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public int getAcc_safety_amount() {
		return acc_safety_amount;
	}
	public void setAcc_safety_amount(int acc_safety_amount) {
		this.acc_safety_amount = acc_safety_amount;
	}
	public Integer getAcc_tiq_amount() {
		return acc_tiq_amount;
	}
	public void setAcc_tiq_amount(Integer acc_tiq_amount) {
		this.acc_tiq_amount = acc_tiq_amount;
	}
	public String getUpdate_date() {
		return update_date;
	}
	public void setUpdate_date(String update_date) {
		this.update_date = update_date;
	}
	
	
}
