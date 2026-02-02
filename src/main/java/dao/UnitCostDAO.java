package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.AccInfoViewVO;
import vo.ModelInfoViewVO;
import vo.PurchaseCostViewVO;
import vo.UnitCostVO;

public class UnitCostDAO {
	SqlSession sqlSession;
	public UnitCostDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}

	public List<PurchaseCostViewVO> selectCostView() {
		List<PurchaseCostViewVO> viewVO = sqlSession.selectList("pr.cost_view");
		return viewVO;
	}

	public List<PurchaseCostViewVO> selectAccCostView() {
		List<PurchaseCostViewVO> viewVO = sqlSession.selectList("pr.acc_cost_view");
		return viewVO;
	}

	public List<ModelInfoViewVO> selectModelList(){
		List<ModelInfoViewVO> modelInfo = sqlSession.selectList("pr.select_model_info");
		return modelInfo;
	}

	public List<AccInfoViewVO> selectAccList(){
		List<AccInfoViewVO> accInfo = sqlSession.selectList("pr.select_acc_info");
		return accInfo;
	}

	public List<AccInfoViewVO> searchAcc(Map<String, String> textMap){
		List<AccInfoViewVO> acc_info = sqlSession.selectList("pr.search_acc", textMap);
		return acc_info;
	}

	public List<ModelInfoViewVO> searchModel(Map<String, String> textMap){
		List<ModelInfoViewVO> model_info = sqlSession.selectList("pr.search_model", textMap);
		return model_info;
	}

	public int updateCost(List<UnitCostVO> updateList) {
		int res = sqlSession.update("pr.pr_cost_update", updateList);
		return res;
	}

	public int selectSeqCostIdx() {
		return sqlSession.selectOne("pr.select_cost_idx");
	}

	public int insertCost(List<UnitCostVO> insertList) {
		int res = sqlSession.insert("pr.pr_cost_insert", insertList);
		return res;
	}

	public List<PurchaseCostViewVO> searchPrCost(String searchText){
		List<PurchaseCostViewVO> prCostList = sqlSession.selectList("pr.search_pr_cost", searchText);
		return prCostList;
	}

	public UnitCostVO selectCostByIdx(int cost_idx) {
		UnitCostVO compVO = sqlSession.selectOne("pr.select_by_cost_idx", cost_idx);
		return compVO;
	}
	
	public int updateCostOne(UnitCostVO vo) {
		int res = sqlSession.update("pr.pr_cost_update_one", vo);
		return res;
	}
	
	public int insertCostOne(UnitCostVO vo) {
		int res = sqlSession.update("pr.pr_cost_insert_one", vo);
		return res;
	}
	
	public List<PurchaseCostViewVO> searchPrCostByConditions(Map<String, String> conditions){
		List<PurchaseCostViewVO> search_result = sqlSession.selectList("pr.search_pr_cost", conditions);
		return search_result;
	}
	
	public List<PurchaseCostViewVO> searchAccCostByConditions(Map<String, String> conditions){
		List<PurchaseCostViewVO> search_result = sqlSession.selectList("pr.search_pr_cost", conditions);
		return search_result;
	}
	//페이징된 모델 리스트 조회
	public List<ModelInfoViewVO> selectModelListByRange(Map<String, Integer> range) {
		return sqlSession.selectList("models.select_model_list", range);
	}
	//전체 모델 수 조회
	public int getModelCount() {
		return sqlSession.selectOne("models.get_model_total_count");
	}
	public List<ModelInfoViewVO> searchModelPaging(Map<String, Object> map) {
		return sqlSession.selectList("models.search_model_paging", map);
	}
	public int getSearchModelCount(Map<String, Object> map) {
		return sqlSession.selectOne("models.search_model_count", map);
	}
	
	public List<AccInfoViewVO> searchAccPage(Map<String, Object> map) {
	    return sqlSession.selectList("models.searchAccPage", map);
	}

	public int searchAccTotalCount(Map<String, Object> map) {
	    return sqlSession.selectOne("models.searchAccTotalCount", map);
	}
	// 페이징된 악세사리 리스트 조회
	public List<AccInfoViewVO> selectAccListByRange(Map<String, Integer> range) {
	    return sqlSession.selectList("models.selectAccListByRange", range);
	}

	// 악세사리 전체 수 조회
	public int getAccCount() {
	    return sqlSession.selectOne("models.getAccCount");
	}
	public List<ModelInfoViewVO> selectModelIdList() {
        return sqlSession.selectList("q.model_id_list");
    }
}
