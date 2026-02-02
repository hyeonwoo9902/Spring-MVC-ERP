package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.PurchaseOrderDetailVO;
import vo.PurchaseOrderVO;
import vo.PurchaseOrderViewVO;
import vo.PurchaseRequestDetailVO;
import vo.PurchaseRequestViewVO;

public class PurchaseOrderDAO {
   SqlSession sqlSession;
   public void setSqlSession(SqlSession sqlSession) {
      this.sqlSession = sqlSession;
   }
   
   public List<PurchaseOrderViewVO> selectPOList(){
      List<PurchaseOrderViewVO> list = sqlSession.selectList("po.select_po_list");
      return list;
   }
   
   public List<PurchaseRequestViewVO> selectPRList(){
      List<PurchaseRequestViewVO> prList = sqlSession.selectList("po.select_pr_list");
      return prList;
   }
   
   public List<PurchaseRequestDetailVO> selectPRDetail(int pr_idx){
      List<PurchaseRequestDetailVO> prDetail = sqlSession.selectList("po.select_pr_detail", pr_idx);
      return prDetail;
   }
   
   /** PO INSERT: 매퍼에서 selectKey로 vo.po_idx 바인딩 → 반환은 po_idx */
    public int insertPO(PurchaseOrderVO vo) {
        sqlSession.insert("po.insert_po", vo);
        return vo.getPo_idx();
    }

    /** PO_DETAIL INSERT: VO 그대로 전달 */
    public int insertPODetail(PurchaseOrderDetailVO vo) {
        return sqlSession.insert("po.insert_po_detail", vo);
    }

    /** PR 상태 '진행중' 업데이트 */
    public int updatePRStatus(int pr_idx) {
        return sqlSession.update("po.update_pr_status", pr_idx);
    }
   
   public int updatePOStatus(int po_idx) {
      int res = sqlSession.update("po.update_po_status", po_idx);
      Integer pr_idx = sqlSession.selectOne("po.select_pr_idx", po_idx);
      if(pr_idx != null) {
         sqlSession.update("po.com_pr_status", pr_idx);
      }
      return res;
   }
   public int deletePOById(int po_idx) {
       return sqlSession.delete("po.deletePOById", po_idx);
   }   
    /** 특정 PO의 상세 항목 목록 조회 */
    public List<PurchaseOrderDetailVO> selectPODetailList(int po_idx) {
        return sqlSession.selectList("po.selectPODetailList", po_idx);
    }

    /** 모델 인벤토리에 수량 추가 */
    public void updateModelInventory(String model_id, int amount) {
        var param = new java.util.HashMap<String, Object>();
        param.put("model_id", model_id);
        param.put("amount", amount);
        sqlSession.update("po.updateModelInventory", param);
    }

    /** 악세사리 인벤토리에 수량 추가 */
    public void updateAccessoryInventory(String accessories_id, int amount) {
        var param = new java.util.HashMap<String, Object>();
        param.put("accessories_id", accessories_id);
        param.put("amount", amount);
        sqlSession.update("po.updateAccessoryInventory", param);
    }
   
   
   
   
   
   
   
   
   
   
   
   
   
   
}
