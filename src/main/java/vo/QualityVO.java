package vo;

import java.util.Date;

public class QualityVO {
    private String quality_code;
    private String product_code;
    private String user_id;
    private String nspection_code;    // 오타 주의! (DB 컬럼명 그대로)
    private Date nspection_date;      // 오타 주의! (DB 컬럼명 그대로)
    private int defect_ea;
    private String result;
    private String note;

    public String getQuality_code() {
        return quality_code;
    }
    public void setQuality_code(String quality_code) {
        this.quality_code = quality_code;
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
    public String getNspection_code() {
        return nspection_code;
    }
    public void setNspection_code(String nspection_code) {
        this.nspection_code = nspection_code;
    }
    public Date getNspection_date() {
        return nspection_date;
    }
    public void setNspection_date(Date nspection_date) {
        this.nspection_date = nspection_date;
    }
    public int getDefect_ea() {
        return defect_ea;
    }
    public void setDefect_ea(int defect_ea) {
        this.defect_ea = defect_ea;
    }
    public String getResult() {
        return result;
    }
    public void setResult(String result) {
        this.result = result;
    }
    public String getNote() {
        return note;
    }
    public void setNote(String note) {
        this.note = note;
    }
}
