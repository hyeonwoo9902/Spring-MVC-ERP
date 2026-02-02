package vo;

public class PurchaseCompleteCheckVO {
	
	private String pr_detail_idx, model_id, model_name;
	private int po_idx, amount;
	
	public String getPr_detail_idx() {
		return pr_detail_idx;
	}
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public void setPr_detail_idx(String pr_detail_idx) {
		this.pr_detail_idx = pr_detail_idx;
	}
	public String getModel_name() {
		return model_name;
	}
	public void setModel_name(String model_name) {
		this.model_name = model_name;
	}
	public int getPo_idx() {
		return po_idx;
	}
	public void setPo_idx(int po_idx) {
		this.po_idx = po_idx;
	}
	public int getAmount() {
		return amount;
	}
	public void setAmount(int amount) {
		this.amount = amount;
	}
	
	
	
}

