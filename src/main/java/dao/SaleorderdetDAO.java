package dao;

import java.util.List;
import org.apache.ibatis.session.SqlSession;
import vo.SaleorderdetVO;
import vo.UnitCostVO;

public class SaleorderdetDAO {
    private SqlSession sqlSession;

    public SaleorderdetDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    // order_id별 전체 리스트 조회
    public List<SaleorderdetVO> selectAllByOrderId(String order_id) {
        return sqlSession.selectList("saledet.selectAllByOrderId", order_id);
    }

    // detail_id 자동 생성: 현재 order_id에서 가장 큰 detail_id를 찾아 다음 번호 반환
    public String getNextDetailId(String order_id) {
        String maxId = sqlSession.selectOne("saledet.selectMaxDetailId", order_id);
        if (maxId == null) {
            return "detail_001";
        }
        int num = Integer.parseInt(maxId.substring(7)); // 예: "detail_001" → 001
        num++;
        return String.format("detail_%03d", num); // 예: 2 → "detail_002"
    }

    // SALE_ORDER_DETAIL 테이블에 신규 데이터 추가
    public int insert(SaleorderdetVO vo) {
        return sqlSession.insert("saledet.insert", vo);
    }

    // UNITCOST 테이블에서 model_id별 단가 및 단위 리스트 전체 조회
    public List<UnitCostVO> selectAllModelCost() {
        return sqlSession.selectList("saledet.selectAllModelCost");
    }

    // detail_id 리스트에 해당하는 데이터 일괄 삭제
    public void deleteDetails(List<Integer> detailIds) {
        sqlSession.delete("saledet.deleteDetails", detailIds);
    }

    // ✅ SALES_ORDER_DETAIL + UNITCOST 조인하여 model_id 기준으로 단가, 단위 포함 조회
    public List<SaleorderdetVO> selectSaleorderDetailWithUnitCost() {
        return sqlSession.selectList("saledet.selectSaleorderDetailWithUnitCost");
    }

}
