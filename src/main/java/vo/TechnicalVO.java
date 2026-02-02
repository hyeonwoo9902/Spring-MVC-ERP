package vo;

import java.util.Date;

public class TechnicalVO {
	private String technical_id, technical_name, technical_address, technical_content, technical_email, model_id, product_code, symptom_info;
	private Date reg_date;
	
	public String getTechnical_id() {
		return technical_id;
	}
	public void setTechnical_id(String technical_id) {
		this.technical_id = technical_id;
	}
	public String getTechnical_name() {
		return technical_name;
	}
	public void setTechnical_name(String technical_name) {
		this.technical_name = technical_name;
	}
	public String getTechnical_address() {
		return technical_address;
	}
	public void setTechnical_address(String technical_address) {
		this.technical_address = technical_address;
	}
	public String getTechnical_content() {
		return technical_content;
	}
	public void setTechnical_content(String technical_content) {
		this.technical_content = technical_content;
	}
	public String getTechnical_email() {
		return technical_email;
	}
	public void setTechnical_email(String technical_email) {
		this.technical_email = technical_email;
	}
	public String getModel_id() {
		return model_id;
	}
	public void setModel_id(String model_id) {
		this.model_id = model_id;
	}
	public String getProduct_code() {
		return product_code;
	}
	public void setProduct_code(String product_code) {
		this.product_code = product_code;
	}
	public String getSymptom_info() {
		return symptom_info;
	}
	public void setSymptom_info(String symptom_info) {
		this.symptom_info = symptom_info;
	}
	public Date getReg_date() {
		return reg_date;
	}
	public void setReg_date(Date reg_date) {
		this.reg_date = reg_date;
	}
}
