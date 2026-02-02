package vo;

public class MaterialInventoryVO {
	private String model_id;           // 모델 ID
    private String month_inv_idx;      // 자재 ID
    private int amount;                // 수량
    private String unit;               // 단위
    private int safety_amount;         // 안전재고
    private Integer tiq_amount;        // 투입예정 수량 (nullable)
    private String update_date;
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public String getMonth_inv_idx() {
		return month_inv_idx;
	}
	public void setMonth_inv_idx(String month_inv_idx) {
		this.month_inv_idx = month_inv_idx;
	}
	public int getAmount() {
		return amount;
	}
	public void setAmount(int amount) {
		this.amount = amount;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public int getSafety_amount() {
		return safety_amount;
	}
	public void setSafety_amount(int safety_amount) {
		this.safety_amount = safety_amount;
	}
	public Integer getTiq_amount() {
		return tiq_amount;
	}
	public void setTiq_amount(Integer tiq_amount) {
		this.tiq_amount = tiq_amount;
	}
	public String getUpdate_date() {
		return update_date;
	}
	public void setUpdate_date(String update_date) {
		this.update_date = update_date;
	} 
    
}
