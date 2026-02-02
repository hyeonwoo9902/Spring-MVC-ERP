package vo;

import java.util.Date;

public class SaleorderVO {
    private String order_id;
    private Date order_day;
    private Date shipment_date;
    private String order_status;
    private String order_type;
    private String user_id;
    private String business_id;
    private String remark;

    public String getOrder_id() {
        return order_id;
    }
    public void setOrder_id(String order_id) {
        this.order_id = order_id;
    }

    public Date getOrder_day() {
        return order_day;
    }
    public void setOrder_day(Date order_day) {
        this.order_day = order_day;
    }

    public Date getShipment_date() {
        return shipment_date;
    }
    public void setShipment_date(Date shipment_date) {
        this.shipment_date = shipment_date;
    }

    public String getOrder_status() {
        return order_status;
    }
    public void setOrder_status(String order_status) {
        this.order_status = order_status;
    }

    public String getOrder_type() {
        return order_type;
    }
    public void setOrder_type(String order_type) {
        this.order_type = order_type;
    }

    public String getUser_id() {
        return user_id;
    }
    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }

    public String getBusiness_id() {
        return business_id;
    }
    public void setBusiness_id(String business_id) {
        this.business_id = business_id;
    }

    public String getRemark() {
        return remark;
    }
    public void setRemark(String remark) {
        this.remark = remark;
    }
}
