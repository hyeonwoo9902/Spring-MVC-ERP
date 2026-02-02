package vo;

public class PurchaseRequestDetailVO {
	private int pr_detail_idx, pr_idx, amount, exchange_rate, cost;
	private String model_id, model_name, unit, procurement, business_id, deli_date, currency, remark;
	public int getPr_detail_idx() {
		return pr_detail_idx;
	}
	public void setPr_detail_idx(int pr_detail_idx) {
		this.pr_detail_idx = pr_detail_idx;
	}
	public int getPr_idx() {
		return pr_idx;
	}
	public void setPr_idx(int pr_idx) {
		this.pr_idx = pr_idx;
	}
	public int getAmount() {
		return amount;
	}
	public void setAmount(int amount) {
		this.amount = amount;
	}
	public int getExchange_rate() {
		return exchange_rate;
	}
	public void setExchange_rate(int exchange_rate) {
		this.exchange_rate = exchange_rate;
	}
	public int getCost() {
		return cost;
	}
	public void setCost(int cost) {
		this.cost = cost;
	}
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public String getModel_name() {
		return model_name;
	}
	public void setModel_name(String model_name) {
		this.model_name = model_name;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public String getProcurement() {
		return procurement;
	}
	public void setProcurement(String procurement) {
		this.procurement = procurement;
	}
	public String getBusiness_id() {
		return business_id;
	}
	public void setBusiness_id(String business_id) {
		this.business_id = business_id;
	}
	public String getDeli_date() {
		return deli_date;
	}
	public void setDeli_date(String deli_date) {
		this.deli_date = deli_date;
	}
	public String getCurrency() {
		return currency;
	}
	public void setCurrency(String currency) {
		this.currency = currency;
	}
	public String getRemark() {
		return remark;
	}
	public void setRemark(String remark) {
		this.remark = remark;
	}
	
}
