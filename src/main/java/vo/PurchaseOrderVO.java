package vo;

public class PurchaseOrderVO {
   private int po_idx, pr_idx, department_id;
   private String user_id, po_date, po_status;
   public int getPo_idx() {
      return po_idx;
   }
   public void setPo_idx(int po_idx) {
      this.po_idx = po_idx;
   }
   public int getPr_idx() {
      return pr_idx;
   }
   public void setPr_idx(int pr_idx) {
      this.pr_idx = pr_idx;
   }
   public int getDepartment_id() {
      return department_id;
   }
   public void setDepartment_id(int department_id) {
      this.department_id = department_id;
   }
   public String getUser_id() {
      return user_id;
   }
   public void setUser_id(String user_id) {
      this.user_id = user_id;
   }
   public String getPo_date() {
      return po_date;
   }
   public void setPo_date(String po_date) {
      this.po_date = po_date;
   }
   public String getPo_status() {
      return po_status;
   }
   public void setPo_status(String po_status) {
      this.po_status = po_status;
   }
   
}
