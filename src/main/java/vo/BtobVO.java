package vo;


public class BtobVO {

	
	
	private String business_id,user_id,business_name,business_user,
	business_part,business_addr,business_num,business_deal,business_country,remark,business_start;



	public String getBusiness_start() {
		return business_start;
	}

	public void setBusiness_start(String business_start) {
		String bs = business_start.split(" ")[0];
		this.business_start = bs;
	}

	public String getBusiness_id() {
		return business_id;
	}

	public void setBusiness_id(String business_id) {
		this.business_id = business_id;
	}

	public String getUser_id() {
		return user_id;
	}

	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}

	public String getBusiness_name() {
		return business_name;
	}

	public void setBusiness_name(String business_name) {
		this.business_name = business_name;
	}

	public String getBusiness_user() {
		return business_user;
	}

	public void setBusiness_user(String business_user) {
		this.business_user = business_user;
	}

	public String getBusiness_part() {
		return business_part;
	}

	public void setBusiness_part(String business_part) {
		this.business_part = business_part;
	}

	public String getBusiness_addr() {
		return business_addr;
	}

	public void setBusiness_addr(String business_addr) {
		this.business_addr = business_addr;
	}

	public String getBusiness_num() {
		return business_num;
	}

	public void setBusiness_num(String business_num) {
		this.business_num = business_num;
	}

	public String getBusiness_deal() {
		return business_deal;
	}

	public void setBusiness_deal(String business_deal) {
		this.business_deal = business_deal;
	}

	public String getBusiness_country() {
		return business_country;
	}

	public void setBusiness_country(String business_country) {
		this.business_country = business_country;
	}

	public String getRemark() {
		return remark;
	}

	public void setRemark(String remark) {
		this.remark = remark;
	}

	
}
