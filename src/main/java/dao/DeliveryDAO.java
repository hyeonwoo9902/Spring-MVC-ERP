package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import vo.DeliveryVO;

public class DeliveryDAO {
    private SqlSession sqlSession;

    public DeliveryDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    public List<DeliveryVO> selectList() {
        return sqlSession.selectList("del.del_list");
    }

    public int insert(DeliveryVO vo) {
        return sqlSession.insert("del.del_insert", vo);
    }
    
    // 가장 큰 delivery_id 조회
    public String getMaxDeliveryId() {
        return sqlSession.selectOne("del.max_delivery_id");
    }

    // 가장 큰 tracking_number 조회
    public String getMaxTrackingNumber() {
        return sqlSession.selectOne("del.max_tracking_number");
    }
    
    public List<String> selectOrderIdList() {
        return sqlSession.selectList("sales.select_order_id_list");
    }
    
    // 체크된 id들로 삭제
    public int deleteByIds(String[] delivery_ids) {
        HashMap<String, Object> map = new HashMap<>();
        map.put("ids", delivery_ids);
        return sqlSession.delete("del.del_delete", map);
    }
    

    public int update(Map<String, Object> param) {
        return sqlSession.update("del.update", param);
    }
    
    public DeliveryVO selectById(String delivery_id) {
        return sqlSession.selectOne("del.selectById", delivery_id);
    }



    
}



