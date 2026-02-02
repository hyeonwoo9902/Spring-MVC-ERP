package wrapper;

import java.util.List;

import vo.UnitCostVO;

public class UnitCostForm {
	private List<UnitCostVO> insertList;
	private List<UnitCostVO> updateList;
	
	public List<UnitCostVO> getUpdateList() {
		return updateList;
	}

	public void setUpdateList(List<UnitCostVO> updateList) {
		this.updateList = updateList;
	}

	public List<UnitCostVO> getInsertList() {
		return insertList;
	}

	public void setInsertList(List<UnitCostVO> insertList) {
		this.insertList = insertList;
	}
	
}
