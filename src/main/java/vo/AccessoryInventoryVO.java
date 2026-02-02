package vo;

import java.util.Date;

public class AccessoryInventoryVO {
    private String accessories;
    private String accessories_name;
    private String accessories_info;
    private String model_id;

    private int acc_amount;
    private String unit;
    private int acc_safety_amount;
    private int acc_tiq_amount;
    private Date update_date;

    // getter/setter 전부 추가
    public String getAccessories() {
        return accessories;
    }

    public void setAccessories(String accessories) {
        this.accessories = accessories;
    }

    public String getAccessories_name() {
        return accessories_name;
    }

    public void setAccessories_name(String accessories_name) {
        this.accessories_name = accessories_name;
    }

    public String getAccessories_info() {
        return accessories_info;
    }

    public void setAccessories_info(String accessories_info) {
        this.accessories_info = accessories_info;
    }

    public String getModel_id() {
        return model_id;
    }

    public void setModel_id(String model_id) {
        this.model_id = model_id;
    }

    public int getAcc_amount() {
        return acc_amount;
    }

    public void setAcc_amount(int acc_amount) {
        this.acc_amount = acc_amount;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public int getAcc_safety_amount() {
        return acc_safety_amount;
    }

    public void setAcc_safety_amount(int acc_safety_amount) {
        this.acc_safety_amount = acc_safety_amount;
    }

    public int getAcc_tiq_amount() {
        return acc_tiq_amount;
    }

    public void setAcc_tiq_amount(int acc_tiq_amount) {
        this.acc_tiq_amount = acc_tiq_amount;
    }

    public Date getUpdate_date() {
        return update_date;
    }

    public void setUpdate_date(Date update_date) {
        this.update_date = update_date;
    }
}
