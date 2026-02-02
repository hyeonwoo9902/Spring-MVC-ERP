package dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.Emc_listVO;

public class Emc_listDAO {

    private SqlSession sqlSession;

    public Emc_listDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    // 전체 목록 조회
    public List<Emc_listVO> selectList() {
        return sqlSession.selectList("e.emc_list");
    }

    // 단일 조회 (PK 기준)
    public Emc_listVO selectOne(String user_id) {
        return sqlSession.selectOne("e.selectOne", user_id);
    }

    // 등록
    public void insert(Emc_listVO vo) {
        sqlSession.insert("e.insert", vo);
    }

    // 수정
    public void update(Emc_listVO vo) {
        sqlSession.update("e.update", vo);
    }

    // 삭제 by user_id (직접)
    public void delete(String user_id) {
        sqlSession.delete("e.delete", user_id); // 주의: e.delete는 XML에 없음 -> 필요 시 추가
    }

    // 삭제 by emp_num (user_employees → emc_list 연동 삭제)
    public void deleteByEmpNum(String emp_num) {
        sqlSession.delete("e.deleteByEmpNum", emp_num);
    }
}
