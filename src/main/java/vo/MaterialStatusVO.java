package vo;

public class MaterialStatusVO {
	private String material_type;
	private String material_id;
	private String material_name;
	private String unit;
	private int current_qty;
	private int incoming_po_qty;
	private int incoming_pr_qty;
	private int outgoing_qty;
	private int safety_qty;
	public String getMaterial_type() {
		return material_type;
	}
	public void setMaterial_type(String material_type) {
		this.material_type = material_type;
	}
	public String getMaterial_id() {
		return material_id;
	}
	public void setMaterial_id(String material_id) {
		this.material_id = material_id;
	}
	public String getMaterial_name() {
		return material_name;
	}
	public void setMaterial_name(String material_name) {
		this.material_name = material_name;
	}
	public String getUnit() {
		return unit;
	}
	public void setUnit(String unit) {
		this.unit = unit;
	}
	public int getCurrent_qty() {
		return current_qty;
	}
	public void setCurrent_qty(int current_qty) {
		this.current_qty = current_qty;
	}
	public int getIncoming_po_qty() {
		return incoming_po_qty;
	}
	public void setIncoming_po_qty(int incoming_po_qty) {
		this.incoming_po_qty = incoming_po_qty;
	}
	public int getIncoming_pr_qty() {
		return incoming_pr_qty;
	}
	public void setIncoming_pr_qty(int incoming_pr_qty) {
		this.incoming_pr_qty = incoming_pr_qty;
	}
	public int getOutgoing_qty() {
		return outgoing_qty;
	}
	public void setOutgoing_qty(int outgoing_qty) {
		this.outgoing_qty = outgoing_qty;
	}
	public int getSafety_qty() {
		return safety_qty;
	}
	public void setSafety_qty(int safety_qty) {
		this.safety_qty = safety_qty;
	}
	
}
