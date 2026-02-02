package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.QaVO;
import vo.UnitCostVO;
import vo.User_employeesVO;

public class QaDAO {
    private SqlSession sqlSession;

    public QaDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }
    
    public List<QaVO> selectList() {
        return sqlSession.selectList("qa.qa_list");
    }


    public List<QaVO> selectList(String keyword) {
        Map<String, Object> param = new HashMap<String, Object>();
        param.put("keyword", keyword);
        return sqlSession.selectList("qa.qa_list", param);
    }


    public int insert(QaVO vo) {
        return sqlSession.insert("qa.insert", vo);
    }

    public int update(QaVO vo) {
        return sqlSession.update("qa.update", vo);
    }

    public int deleteList(List<String> qaIdList) {
        return sqlSession.delete("qa.deleteList", qaIdList);
    }
    
    public List<QaVO> selectJoinList() {
        return sqlSession.selectList("qa.qa_list_join");
    }
    public List<User_employeesVO> selectListByDeptId() {
        return sqlSession.selectList("u.selectListByDeptId");
    }

    public List<UnitCostVO> selectModelList() {
        return sqlSession.selectList("qa.selectModelList");
    }
}
