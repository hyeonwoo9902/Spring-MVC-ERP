package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;
import vo.BtobVO;
import vo.User_employeesVO;

public class BtobDAO {
    private SqlSession sqlSession;

    public BtobDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    public List<BtobVO> selectList() {
        return sqlSession.selectList("b.btob_list");
    }

    public int insert(BtobVO vo) {
   
        return sqlSession.insert("b.btob_insert", vo);
    }

    public int update(BtobVO vo) {
        return sqlSession.update("b.btob_update", vo);
    }

    public int delete(String business_id) {
        return sqlSession.delete("b.btob_delete", business_id);
    }

    public BtobVO selectOne(String business_id) {
        return sqlSession.selectOne("b.btob_one", business_id);
    }
    

    
    //검색할때
    public List<BtobVO> searchList(Map<String, Object> param){
       
       return sqlSession.selectList("b.btob_list",param);
    }
    
    public List<BtobVO> selectPurchaseList(){
       return sqlSession.selectList("b.btob_purchase_list");
    }
    public List<User_employeesVO> selectUserList() {
        return sqlSession.selectList("b.selectUserList");
    }
}
