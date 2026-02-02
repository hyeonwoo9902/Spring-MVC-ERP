package vo;

public class SaleorderdetVO {
    private String detail_id;
    private String order_id;
    private String model_id;
    private String unit;
    private Double cost;     // NUMBER(12,2) → Double
    private Integer order_ea;

    // getter/setter
    public String getDetail_id() {
        return detail_id;
    }
    public void setDetail_id(String detail_id) {
        this.detail_id = detail_id;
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

    public String getUnit() {
        return unit;
    }
    public void setUnit(String unit) {
        this.unit = unit;
    }

    public Double getCost() {
        return cost;
    }
    public void setCost(Double cost) {
        this.cost = cost;
    }

    public Integer getOrder_ea() {
        return order_ea;
    }
    public void setOrder_ea(Integer order_ea) {
        this.order_ea = order_ea;
    }
}
