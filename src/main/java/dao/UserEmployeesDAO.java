package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.User_employeesVO;

public class UserEmployeesDAO {
    SqlSession sqlSession;
    

    public UserEmployeesDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    public List<User_employeesVO> selectList() {
        return sqlSession.selectList("u.useremp_list");
    }
    
    public List<User_employeesVO> selectListByDeptId(int deptId) {
        return sqlSession.selectList("u.selectByDeptId", deptId);
    }

    public void delete(String emp_num) {
        sqlSession.delete("u.deleteByEmpNum", emp_num);
    }

    public void deleteByEmpNum(String emp_num) {
        sqlSession.delete("u.deleteByEmpNum", emp_num);
    }

    public int insertUser(User_employeesVO vo) {
        return sqlSession.insert("u.insertUser", vo);
    }

    
    public User_employeesVO findByUserId(String user_id) {
        return sqlSession.selectOne("u.findByUserId", user_id);
    }
 
    public String getNextEmpNum() {
        return sqlSession.selectOne("u.getNextEmpNum");
    }

    public String getNextUserId() {
        return sqlSession.selectOne("u.getNextUserId");
    }

    public boolean isPhoneExists(String phone_number) {
        return sqlSession.selectOne("u.isPhoneExists", phone_number);
    }

    public boolean isEmailExists(String email) {
        return sqlSession.selectOne("u.isEmailExists", email);
    }

 // 전화번호 중복체크 (함수명에도 exists 절대 없음)
    public boolean isDuplicatePhoneNumber(String phone_number) {
        int cnt = sqlSession.selectOne("u.getPhoneNumberCount", phone_number);
        return cnt > 0;
    }

    // 이메일 중복체크 (함수명에도 exists 절대 없음)
    public boolean isDuplicateEmail(String email) {
        int cnt = sqlSession.selectOne("u.getEmailCount", email);
        return cnt > 0;
    }

    
 // emp_num으로 user_id 조회
    public String findUserIdByEmpNum(String emp_num) {
        return sqlSession.selectOne("u.findUserIdByEmpNum", emp_num);
    }

	// 부서번호 정렬 
    public List<User_employeesVO> selectUserdepartment(Map<String, Object> map){
    	return sqlSession.selectList("u.selectUserdepartment",map);
    }

    // UserEmployeesDAO.java
    public List<User_employeesVO> selectTechUsers() {
        return sqlSession.selectList("q.tech_users");
    }

    
}
