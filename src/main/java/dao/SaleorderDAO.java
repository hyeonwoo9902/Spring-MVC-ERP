package dao;

import java.util.List;
import org.apache.ibatis.session.SqlSession;
import vo.SaleorderVO;

public class SaleorderDAO {
    SqlSession sqlSession;
    public SaleorderDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }
    public List<SaleorderVO> selectList(){
        return sqlSession.selectList("sal.selectList");
    }
    public int insert(SaleorderVO vo) {
        return sqlSession.insert("sal.saleorder_insert", vo);
    }
    public int updateSaleorder(SaleorderVO vo) {
        return sqlSession.update("sal.saleorder_update", vo);
    }
    public int delete(String order_id) {
        return sqlSession.delete("sal.saleorder_delete", order_id);
    }
    public String getNextOrderId() {
        String maxId = sqlSession.selectOne("sal.getMaxOrderId");
        int nextNum = 1;
        if (maxId != null && maxId.startsWith("order_")) {
            nextNum = Integer.parseInt(maxId.substring(6)) + 1;
        }
        return String.format("order_%03d", nextNum);
    }
    public Integer getNextOrderIdNum() {
        return sqlSession.selectOne("sal.getNextOrderIdNum");
    }
}
