package dao;

import java.util.List;

import org.apache.ibatis.session.SqlSession;

import vo.VacationVO;

public class VacationDAO {
    private SqlSession sqlSession;

    public VacationDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    public List<VacationVO> selectList() {
        return sqlSession.selectList("v.vac_list");
    }

    public VacationVO selectByUserId(String user_id) {
        return sqlSession.selectOne("v.selectByUserId", user_id);
    }

    public void insert(VacationVO vo) {
        sqlSession.insert("v.insert", vo);
    }

    public void update(VacationVO vo) {
        sqlSession.update("v.update", vo);
    }
    public void updateStatus(int vacation_id, String app_status) {
        VacationVO vo = new VacationVO();
        vo.setVacation_id(vacation_id);
        sqlSession.update("v.updateStatus", vo);
    }

    public void delete(int vacation_id) {
        sqlSession.delete("v.delete", vacation_id);
    }

    				

}
