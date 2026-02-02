package vo;

public class PurchaseOrderDetailVO {
	private int po_detail_idx, po_idx, pr_detail_idx, amount, exchange_rate, cost, total_price;
	private String model_id, model_name, business_id, unit, remark;
	public int getPo_detail_idx() {
		return po_detail_idx;
	}
	public void setPo_detail_idx(int po_detail_idx) {
		this.po_detail_idx = po_detail_idx;
	}
	public int getPo_idx() {
		return po_idx;
	}
	public void setPo_idx(int po_idx) {
		this.po_idx = po_idx;
	}
	public int getPr_detail_idx() {
		return pr_detail_idx;
	}
	public void setPr_detail_idx(int pr_detail_idx) {
		this.pr_detail_idx = pr_detail_idx;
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
	public int getTotal_price() {
		return total_price;
	}
	public void setTotal_price(int total_price) {
		this.total_price = total_price;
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
	public String getBusiness_id() {
		return business_id;
	}
	public void setBusiness_id(String business_id) {
		this.business_id = business_id;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public String getRemark() {
		return remark;
	}
	public void setRemark(String remark) {
		this.remark = remark;
	}
	
}
