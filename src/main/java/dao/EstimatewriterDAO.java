package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.EstimatewriterVO;

public class EstimatewriterDAO {
    private SqlSession sqlSession;

    // 생성자: SqlSession을 주입받음
    public EstimatewriterDAO(SqlSession sqlSession) {
        this.sqlSession = sqlSession;
    }

    // 견적/문의 전체 리스트 조회
    public List<EstimatewriterVO> selectList() {
        return sqlSession.selectList("est2.selectList");
    }

    // 견적/문의 등록 (INSERT)
    public int insert(EstimatewriterVO vo) {
        return sqlSession.insert("est2.insert", vo);
    }
    
 // 하나의 견적 상태 업데이트
    public int updateStatus(String estimate_id, String status) {
        Map<String, Object> map = new HashMap<>();
        map.put("estimate_id", estimate_id);
        map.put("status", status);
        return sqlSession.update("est2.updateStatus", map);
    }



    public int saveReplyAndStatus(String estimateId, String replyContent, String filePath, String status) {
        Map<String, Object> param = new HashMap<>();
        param.put("estimate_id", estimateId);
        param.put("reply_content", replyContent);
        param.put("reply_file_path", filePath);
        param.put("status", status);
        return sqlSession.update("est2.saveReplyAndStatus", param);
    }
    
    
    
}
