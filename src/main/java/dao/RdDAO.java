package dao;

import java.util.List;
import org.apache.ibatis.session.SqlSession;
import vo.RdVO;

public class RdDAO {
    SqlSession sqlSession;

    public RdDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    // 전체 목록
    public List<RdVO> selectList() {
        return sqlSession.selectList("rd.selectList");
    }

    // 단일 조회
    public RdVO selectOne(String researchId) {
        return sqlSession.selectOne("rd.selectOne", researchId);
    }

    // 등록
    public int insert(RdVO vo) {
        return sqlSession.insert("rd.insert", vo);
    }

    // 마지막 연구ID
    public String selectLastResearchId() {
        return sqlSession.selectOne("rd.selectLastResearchId");
    }

    // 수정
    public int update(RdVO vo) {
        return sqlSession.update("rd.update", vo);
    }

    // 삭제
    public int delete(String researchId) {
        return sqlSession.delete("rd.delete", researchId);
    }

    // (뷰 기반 조회 필요시)
    public List<java.util.Map<String, Object>> selectAllView() {
        return sqlSession.selectList("rd.vwrdselectAll");
    }
}
