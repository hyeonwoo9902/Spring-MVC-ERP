package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.TodoVO;

public class TodoDAO {

	SqlSession sqlSession;
	
	public TodoDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<TodoVO> selectList(){
		
		List<TodoVO> list = sqlSession.selectList("t.todo_list");
		
		return list;
	}
	
	public List<TodoVO> selectByMonth(String year , String month){
		Map<String, String> map = new HashMap<String, String>();
		map.put("year", year);
		map.put("month", month);
		return sqlSession.selectList("t.selectByMonth",map);
	} 
	
	public List<TodoVO> selectByDate(String year, String month , String day){
		
		Map<String , String> map = new HashMap<String, String>();
		map.put("year", year);
		map.put("month", month);
		map.put("day", day);
		return sqlSession.selectList("t.selectByDate",map);
	}
	
	public void insert(TodoVO vo) {
		//System.out.println(">>insert호출"+vo.getContent());
		sqlSession.insert("t.insert",vo);
		
	}
	
	public int update(TodoVO vo) {
		return sqlSession.update("t.updateTodo", vo);
	}
	
	public TodoVO selectOne(String todo_id) {
		return sqlSession.selectOne("t.selectOne", todo_id);
	}
	
	public void delete(String todo_id) {
		sqlSession.delete("t.delete", todo_id);
	}
	
}
