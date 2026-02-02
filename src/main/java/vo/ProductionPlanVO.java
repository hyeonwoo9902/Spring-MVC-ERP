package vo;

public class ProductionPlanVO {
	private int plan_ea, plan_id;
	private String order_id, model_id, plan_date, user_id, remark;
	private boolean produced;
	private String quality_status;
	
	private boolean allProductionComplete;

	public boolean isAllProductionComplete() {
	    return allProductionComplete;
	}

	public void setAllProductionComplete(boolean allProductionComplete) {
	    this.allProductionComplete = allProductionComplete;
	}

	public String getQuality_status() { return quality_status; }
	public void setQuality_status(String quality_status) { this.quality_status = quality_status; }


	public boolean isProduced() {
		return produced;
	}
	public void setProduced(boolean produced) {
		this.produced = produced;
	}
	public int getPlan_id() {
		return plan_id;
	}
	public void setPlan_id(int plan_id) {
		this.plan_id = plan_id;
	}
	public int getPlan_ea() {
		return plan_ea;
	}
	public void setPlan_ea(int plan_ea) {
		this.plan_ea = plan_ea;
	}
	public String getOrder_id() {
		return order_id;
	}
	public void setOrder_id(String order_id) {
		this.order_id = order_id;
	}
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public String getPlan_date() {
		return plan_date;
	}
	public void setPlan_date(String plan_date) {
		this.plan_date = plan_date;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public String getRemark() {
		return remark;
	}
	public void setRemark(String remark) {
		this.remark = remark;
	}


}
