package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.AccessoryInventoryVO;
import vo.ProductionPlanVO;
import vo.ProductionVO;
import vo.QualityTestDetailVO;
import vo.QualityTestVO;
import vo.SaleorderVO;
import vo.SaleorderdetVO;

public class ProductionDAO {
	SqlSession sqlSession;

	public ProductionDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}

	public List<SaleorderVO> selectOrderAll(){
		return sqlSession.selectList("s.select_order_all");
	}

	public List<SaleorderdetVO> selectDetailAll(String order_id){
		return sqlSession.selectList("s.select_order_detail_all", order_id);
	}

	public int planInsert(ProductionPlanVO ppVO) {
		return sqlSession.insert("p.plan_insert", ppVO);
	}

	public List<String> getPlannedModelIds(String order_id){
		return sqlSession.selectList("p.get_planned_models", order_id);
	}

	public List<ProductionPlanVO> selectPlannedList(){
		return sqlSession.selectList("p.select_planned_list");
	}

	public List<ProductionPlanVO> selectFullyPlannedOrders() {
	    return sqlSession.selectList("p.select_fully_planned_orders");
	}

	public int updateOrderStatusToProduction(String order_id) {
	    return sqlSession.update("p.update_order_status_to_production", order_id);
	}

	public ProductionPlanVO selectPlanById(int plan_id) {
        return sqlSession.selectOne("p.selectPlanById", plan_id);
    }

	public int insertProduction(ProductionVO vo) {
	    return sqlSession.insert("p.insert_production", vo);
	}

	public int updateSalesStatusToProducing(int plan_id) {
	    return sqlSession.update("p.update_order_status_producing", plan_id);
	}

	public ProductionVO selectProductionByPlanId(int plan_id) {
		return sqlSession.selectOne("p.select_production_by_plan_id", plan_id);
	}

	public int updateProduction(ProductionVO vo) {
		return sqlSession.update("p.update_production", vo);
	}

	public int updateProductionPlanFromProduction(ProductionPlanVO vo) {
		return sqlSession.update("p.update_plan", vo);
	}

	public int getLatestProductionId() {
		return sqlSession.selectOne("p.getLatestProductionId");
	}

	// ✅ 품질 검사 기본 등록 (production_id 기준)
	public int insertInitialTestByProductionId(int production_id) {
	    return sqlSession.insert("p.insertInitialTestByProductionId", production_id);
	}

	// ✅ 상세 품질검사 등록 (예비용)
	public int insertQualityTestDetail(QualityTestDetailVO vo) {
	    return sqlSession.insert("p.insertQualityTestDetail", vo);
	}

	// ✅ 기본 품질검사 조회
	public QualityTestVO selectTestByProductionId(int production_id) {
	    return sqlSession.selectOne("p.selectTestByProductionId", production_id);
	}

	// ✅ 상세 품질검사 조회
	public List<QualityTestDetailVO> selectDetailByTestId(int test_id) {
	    return sqlSession.selectList("p.selectDetailByTestId", test_id);
	}

	// ✅ 수동 삽입 (예외적 상황 시 사용)
	public int insertQualityTest(QualityTestVO vo) {
	    return sqlSession.insert("p.insertQualityTest", vo);
	}

	public List<ProductionVO> selectProductionList(){
		return sqlSession.selectList("p.production_list");
	}
	
	public int getLatestTestId() {
	    return sqlSession.selectOne("p.getLatestTestId");
	}
	
	public List<QualityTestVO> selectQualityList() {
        return sqlSession.selectList("p.selectQualityList");
    }
	
	public QualityTestVO selectTestById(int test_id) {
	    return sqlSession.selectOne("p.selectTestById", test_id);
	}
	
	public int updateTestRemarkById(int test_id, String remark) {
		QualityTestVO vo = new QualityTestVO();
		vo.setTest_id(test_id);
		vo.setTest_remark(remark);
		return sqlSession.update("p.updateTestRemarkById", vo);
	}

	// ✔ 특정 test_id에 연결된 production_id 가져오기
	public int selectProductionIdByTestId(int test_id) {
		return sqlSession.selectOne("p.selectProductionIdByTestId", test_id);
	}

	// ✔ 특정 production_id에 연결된 모든 test 목록
	public List<QualityTestVO> selectTestsByProductionId(int production_id) {
		return sqlSession.selectList("p.selectTestsByProductionId", production_id);
	}

	// ✔ production.quality_status 업데이트
	public int updateProductionQualityStatus(ProductionVO vo) {
		return sqlSession.update("p.updateProductionQualityStatus", vo);
	}


	public int updateTestDetail(QualityTestDetailVO vo) {
		return sqlSession.update("p.updateTestDetail", vo);
	}
	
	public List<AccessoryInventoryVO> selectAccessoriesByModelId(String model_id) {
	    return sqlSession.selectList("p.selectAccessoriesByModelId", model_id);
	}
	public int updateAccessoryInventory(String accessoriesId, String modelId, int newAmount) {
	    Map<String, Object> param = new HashMap<>();
	    param.put("accessoriesId", accessoriesId);
	    param.put("modelId", modelId);
	    param.put("newAmount", newAmount);
	    return sqlSession.update("p.updateAccessoryInventory", param);
	}
	
	public int updateProductionStatus(ProductionVO vo) {
	    return sqlSession.update("p.updateProductionStatus", vo);
	}
	
	public int updateOrderStatusToComplete(int plan_id) {
	    return sqlSession.update("p.updateOrderStatusToComplete", plan_id);
	}
	
	public int selectPlanIdByProductionId(int production_id) {
	    return sqlSession.selectOne("p.selectPlanIdByProductionId", production_id);
	}

	public int updatePlanQualityStatus(ProductionPlanVO vo) {
	    return sqlSession.update("p.updatePlanQualityStatus", vo);
	}
	
	public int selectInventoryAmountByModelId(String model_id) {
	    return sqlSession.selectOne("p.selectInventoryAmountByModelId", model_id);
	}

	public void updateInventoryAmount(String model_id, int updatedAmount) {
	    Map<String, Object> param = new HashMap<>();
	    param.put("model_id", model_id);
	    param.put("amount", updatedAmount);
	    sqlSession.update("p.updateInventoryAmount", param);
	}
	
	public int countNotCompletedProductions(int plan_id) {
	    return sqlSession.selectOne("p.countNotCompletedProductions", plan_id);
	}

}
