package vo;

import java.util.Date;

public class VisitsupportVO {

   private String form_id, company_name, company_addr, dept_name, manager_name, manager_phone, remark, visit_status;
  
public String getVisit_status() {
	return visit_status;
}

public void setVisit_status(String visit_status) {
	this.visit_status = visit_status;
}

private Date reg_date;

public Date getReg_date() {
	return reg_date;
}

public void setReg_date(Date reg_date) {
	this.reg_date = reg_date;
}

public String getForm_id() {
	return form_id;
}

public void setForm_id(String form_id) {
	this.form_id = form_id;
}

public String getCompany_name() {
	return company_name;
}

public void setCompany_name(String company_name) {
	this.company_name = company_name;
}

public String getCompany_addr() {
	return company_addr;
}

public void setCompany_addr(String company_addr) {
	this.company_addr = company_addr;
}

public String getDept_name() {
	return dept_name;
}

public void setDept_name(String dept_name) {
	this.dept_name = dept_name;
}

public String getManager_name() {
	return manager_name;
}

public void setManager_name(String manager_name) {
	this.manager_name = manager_name;
}

public String getManager_phone() {
	return manager_phone;
}

public void setManager_phone(String manager_phone) {
	this.manager_phone = manager_phone;
}

public String getRemark() {
	return remark;
}

public void setRemark(String remark) {
	this.remark = remark;
}
  
}