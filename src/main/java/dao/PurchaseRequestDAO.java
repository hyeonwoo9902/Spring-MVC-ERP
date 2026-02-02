package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.PurchaseCostViewVO;
import vo.PurchaseRequestDetailVO;
import vo.PurchaseRequestVO;
import vo.PurchaseRequestViewVO;

public class PurchaseRequestDAO {
	SqlSession sqlSession;
	public PurchaseRequestDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<PurchaseRequestViewVO> selectPRList(){
		List<PurchaseRequestViewVO> prList = sqlSession.selectList("pr.pr_list_all");
		return prList;
	}
	
	public List<PurchaseCostViewVO> selectCostView() {
		List<PurchaseCostViewVO> viewVO = sqlSession.selectList("pr.cost_view");
		return viewVO;
	}
	public List<PurchaseCostViewVO> searchPrCost(String searchText, String type) {
	    Map<String, Object> paramMap = new HashMap<>();
	    paramMap.put("search_text", searchText);
	    paramMap.put("type", type);

	    return sqlSession.selectList("pr.searchPrCostByType", paramMap);
	}
	
	public int deleteCost(List<String> costIdxList) {
		int res = sqlSession.delete("pr.pr_cost_delete", costIdxList);
		return res;
	}
	
	public List<PurchaseCostViewVO> searchPrCost(String searchText){
		List<PurchaseCostViewVO> prCostList = sqlSession.selectList("pr.search_pr_cost", searchText);
		return prCostList;
	}
	
	public int insertPR(PurchaseRequestVO prVO) {
		int res = sqlSession.insert("pr.insert_pr", prVO);
		return res;
	}
	
	public int insertPrDetail(PurchaseRequestDetailVO prDetailVO, int pr_idx) {
		Map<String, Object> prDetailMap = new HashMap<String, Object>();
		prDetailMap.put("prDetailVO", prDetailVO);
		prDetailMap.put("pr_idx", pr_idx);
		int res = sqlSession.insert("pr.insert_pr_detail", prDetailMap);
		return res;
	}
	
	public List<PurchaseRequestDetailVO> selectPRDetail(int pr_idx){
		List<PurchaseRequestDetailVO> prDetailList = sqlSession.selectList("pr.pr_detail_select", pr_idx);
		return prDetailList;
	}
	
	public int selectDeptNum(int pr_idx) {
		int dept_num = sqlSession.selectOne("pr.select_dept_num", pr_idx);
		return dept_num;
	}
	
	public String selectDeptName(int dept_num) {
		String dept_name = sqlSession.selectOne("pr.select_dept_name", dept_num);
		return dept_name;
	}
	
	public String selectUserName(int pr_idx) {
		String user_name = sqlSession.selectOne("pr.select_user_name", pr_idx);
		return user_name;
	}
	
	public List<PurchaseRequestViewVO> searchPrListByConditions(Map<String, String> paramMap){
		List<PurchaseRequestViewVO> prList = sqlSession.selectList("pr.search_pr_list", paramMap);
		return prList;
	}
}
