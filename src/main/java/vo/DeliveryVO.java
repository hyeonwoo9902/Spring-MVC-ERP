package vo;

import java.util.Date;

public class DeliveryVO {
    private String delivery_id;
    private String tracking_number;
    private String delivery_status;
    private String shipment_type;
    private Date delivery_date;
    private Date reg_date;
	private String order_id;

    // Getter and Setter for deliveryId
   

    

   
	public String getDelivery_id() {
		return delivery_id;
	}

	public void setDelivery_id(String delivery_id) {
		this.delivery_id = delivery_id;
	}

	public String getTracking_number() {
		return tracking_number;
	}

	public void setTracking_number(String tracking_number) {
		this.tracking_number = tracking_number;
	}

	public String getDelivery_status() {
		return delivery_status;
	}

	public void setDelivery_status(String delivery_status) {
		this.delivery_status = delivery_status;
	}

	public String getShipment_type() {
		return shipment_type;
	}

	public void setShipment_type(String shipment_type) {
		this.shipment_type = shipment_type;
	}

	public Date getDelivery_date() {
		return delivery_date;
	}

	public void setDelivery_date(Date delivery_date) {
		this.delivery_date = delivery_date;
	}

	public Date getReg_date() {
		return reg_date;
	}

	public void setReg_date(Date reg_date) {
		this.reg_date = reg_date;
	}

	public String getOrder_id() {
		return order_id;
	}

	public void setOrder_id(String order_id) {
		this.order_id = order_id;
	}

	@Override
    public String toString() {
        return "DeliveryVO [deliveryId=" + delivery_id + ", trackingNumber=" + tracking_number +
               ", deliveryStatus=" + delivery_status + ", shipmentType=" + shipment_type +
               ", deliveryDate=" + delivery_date + ", regDate=" + reg_date + "]";
    }
}
