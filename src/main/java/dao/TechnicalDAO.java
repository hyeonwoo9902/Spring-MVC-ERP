package dao;

import java.util.List;
import org.apache.ibatis.session.SqlSession;

import vo.TechnicalVO;

public class TechnicalDAO {
    SqlSession sqlSession;

    public TechnicalDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    public List<TechnicalVO> selectList() {
        return sqlSession.selectList("tec.selectList");
    }
}
