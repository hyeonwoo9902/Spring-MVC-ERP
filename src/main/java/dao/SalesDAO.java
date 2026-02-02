package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.SalesVO;
import vo.User_employeesVO;

public class SalesDAO {

	SqlSession sqlSession;
	
	public SalesDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<SalesVO> selectList(){
		
		List<SalesVO> list = sqlSession.selectList("s.sales_list");
		
		return list;
		
	}
	
	//검색
	public List<SalesVO> saleList(Map<String, Object> param){
		
		List<SalesVO> list = sqlSession.selectList("s.sales_list" , param);
		
		return list;
		
	}
	
	public List<User_employeesVO> selectUserList(){
		return sqlSession.selectList("s.selectUser");
	}
	
}
