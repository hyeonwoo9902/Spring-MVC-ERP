package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.JogicVO;

public class JogicDAO {
	SqlSession sqlSession;
	public JogicDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	public List<JogicVO> selectList() {
	    return sqlSession.selectList("u.selectListSorted");
	}
	public JogicVO selectOne(String emp_num) {
		return sqlSession.selectOne("u.jogic_one", emp_num);
	}
	public int insert(JogicVO vo) {
		return sqlSession.insert("u.jogic_insert", vo);
	}
	public int update(JogicVO vo) {
		return sqlSession.update("u.jogic_update", vo);
	}
	public int delete(String emp_num) {
		return sqlSession.delete("u.jogic_delete", emp_num);
	}
	
	//정렬함수
	public List<JogicVO> selectListSorted(Map<String, Object> map){
		return sqlSession.selectList("u.selectListSorted",map);
	}
	
}
