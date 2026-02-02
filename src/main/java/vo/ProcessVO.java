package vo;

public class ProcessVO {
	private String process_code, product_code, user_id, instrtction, duation, step_name ,remark;
	public String getInstrtction() {
		return instrtction;
	}
	public void setInstrtction(String instrtction) {
		this.instrtction = instrtction;
	}
	public String getStep_name() {
		return step_name;
	}
	public void setStep_name(String step_name) {
		this.step_name = step_name;
	}
	private int equipment_id, procedure_order;
	public String getProcess_code() {
		return process_code;
	}
	public void setProcess_code(String process_code) {
		this.process_code = process_code;
	}
	public String getProduct_code() {
		return product_code;
	}
	public void setProduct_code(String product_code) {
		this.product_code = product_code;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	
	
	public String getDuation() {
		return duation;
	}
	public void setDuation(String duation) {
		this.duation = duation;
	}
	public String getRemark() {
		return remark;
	}
	public void setRemark(String remark) {
		this.remark = remark;
	}
	public int getEquipment_id() {
		return equipment_id;
	}
	public void setEquipment_id(int equipment_id) {
		this.equipment_id = equipment_id;
	}
	public int getProcedure_order() {
		return procedure_order;
	}
	public void setProcedure_order(int procedure_order) {
		this.procedure_order = procedure_order;
	}
}
