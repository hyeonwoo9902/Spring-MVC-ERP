package dao;

import java.util.List;
import org.apache.ibatis.session.SqlSession;
import vo.VisitsupportVO;

public class VisitsupportDAO {

	private final SqlSession sqlSession;

	public VisitsupportDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}

	public List<VisitsupportVO> selectList() {
		return sqlSession.selectList("vis.selectList");
	}

	public int insert(VisitsupportVO vo) {
		return sqlSession.insert("vis.insert", vo);
	}

	public int updateVisitStatus(String form_Id) {
		return sqlSession.update("vis.updateVisitStatus", form_Id);
	}
}
