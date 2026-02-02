package vo;

public class MonthlyInventoryVO {
	
    private String month_inv_idx, model_id;
    private java.sql.Date invDate;
    private int month_inv_amount, month_safety_amount;
    private Integer month_tiq_amount; // null 가능
    
	public String getMonth_inv_idx() {
		return month_inv_idx;
	}
	public void setMonth_inv_idx(String month_inv_idx) {
		this.month_inv_idx = month_inv_idx;
	}
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public java.sql.Date getInvDate() {
		return invDate;
	}
	public void setInvDate(java.sql.Date invDate) {
		this.invDate = invDate;
	}
	public int getMonth_inv_amount() {
		return month_inv_amount;
	}
	public void setMonth_inv_amount(int month_inv_amount) {
		this.month_inv_amount = month_inv_amount;
	}
	public int getMonth_safety_amount() {
		return month_safety_amount;
	}
	public void setMonth_safety_amount(int month_safety_amount) {
		this.month_safety_amount = month_safety_amount;
	}
	public Integer getMonth_tiq_amount() {
		return month_tiq_amount;
	}
	public void setMonth_tiq_amount(Integer month_tiq_amount) {
		this.month_tiq_amount = month_tiq_amount;
	}
    
	
   
}

