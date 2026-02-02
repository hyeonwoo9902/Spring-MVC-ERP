package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.RmaVO;

public class RmaDAO {
    SqlSession sqlSession;

    public RmaDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    // 1. 전체 리스트(검색 포함)
    public List<RmaVO> selectList(String keyword) {
        Map<String, Object> param = new HashMap<String, Object>();
        param.put("keyword", keyword);
        return sqlSession.selectList("r.rma_list", param);
    }

    // 2. 단건 조회
    public RmaVO selectOne(String rma_id) {
        return sqlSession.selectOne("r.rma_one", rma_id);
    }

    // 3. 등록
    public int insert(RmaVO vo) {
        return sqlSession.insert("r.rma_insert", vo);
    }

    // 4. 수정
    public int update(RmaVO vo) {
        return sqlSession.update("r.rma_update", vo);
    }

    // 5. 삭제
    public int delete(String rma_id) {
        return sqlSession.delete("r.rma_delete", rma_id);
    }

    
    // ✅ RMA + 생산계획에서 order_id까지 조인 조회하는 메서드
    public List<RmaVO> selectListWithOrder() {
        return sqlSession.selectList("r.rma_with_order");
    }
    
    // production_plan 테이블에서 order_id 목록만 조회
    public List<String> selectOrderListOnly() {
        return sqlSession.selectList("r.selectOrderListOnly");
    }

}
