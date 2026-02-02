package vo;

import java.util.Date;

public class EstimatewriterVO {
    private String estimate_id;
    private String title;
    private String estimate;
    private String company_name;
    private String estw_manger;
    private String estw_tel;
    private String estw_email;
    private String estw_dept;
    private String estw_position;
    private String file_path;
    private String status;
    private Date reg_date;
    
    public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getEstimate_id() {
		return estimate_id;
	}
	public void setEstimate_id(String estimate_id) {
		this.estimate_id = estimate_id;
	}
	
	public String getEsimatew_id() {
        return estimate_id;
    }
    public void setEsimatew_id(String esimatew_id) {
        this.estimate_id = esimatew_id;
    }
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public String getEstimate() {
        return estimate;
    }
    public void setEstimate(String estimate) {
        this.estimate = estimate;
    }
    public String getCompany_name() {
        return company_name;
    }
    public void setCompany_name(String company_name) {
        this.company_name = company_name;
    }
    public String getEstw_manger() {
        return estw_manger;
    }
    public void setEstw_manger(String estw_manger) {
        this.estw_manger = estw_manger;
    }
    public String getEstw_tel() {
        return estw_tel;
    }
    public void setEstw_tel(String estw_tel) {
        this.estw_tel = estw_tel;
    }
    public String getEstw_email() {
        return estw_email;
    }
    public void setEstw_email(String estw_email) {
        this.estw_email = estw_email;
    }
    public String getEstw_dept() {
        return estw_dept;
    }
    public void setEstw_dept(String estw_dept) {
        this.estw_dept = estw_dept;
    }
    public String getEstw_position() {
        return estw_position;
    }
    public void setEstw_position(String estw_position) {
        this.estw_position = estw_position;
    }
    public String getFile_path() {
        return file_path;
    }
    public void setFile_path(String file_path) {
        this.file_path = file_path;
    }
    public Date getReg_date() {
        return reg_date;
    }
    public void setReg_date(Date reg_date) {
        this.reg_date = reg_date;
    }
}
