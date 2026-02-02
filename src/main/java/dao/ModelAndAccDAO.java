package dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.AccVO;
import vo.CategoriesVO;
import vo.ModelVO;
import vo.SeriesVO;

public class ModelAndAccDAO {
	SqlSession sqlSession;
	public ModelAndAccDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<CategoriesVO> selectCategory(){
		return sqlSession.selectList("models.select_categories");
	}
	
	public List<SeriesVO> selectSeries(String category_id){
		return sqlSession.selectList("models.select_series", category_id);
	}
	
	public int insertAccessory(AccVO vo) {
		return sqlSession.insert("models.insert_acc", vo);
	}
	
	public int insertItem(ModelVO vo) {
		return sqlSession.insert("models.insert_item", vo);
	}
	
	public List<ModelVO> searchModelByKeyword(String keyword){
		return sqlSession.selectList("models.search_models", keyword);
	}
	
	public List<ModelVO> selectPagedModels(){
		return sqlSession.selectList("models.select_model_all");
	}
	
	public List<AccVO> selectAccAll(){
		return sqlSession.selectList("models.select_acc_all");
	}
	
	public List<ModelVO> selectModelAll(){
		return sqlSession.selectList("models.select_model_all");
	}
	
	//페이징 추가
	public List<ModelVO> searchModelByKeyword(String keyword, int offset, int limit) {
	    Map<String, Object> param = new HashMap<>();
	    param.put("keyword", keyword);
	    param.put("offset", offset);
	    param.put("limit", limit);
	    return sqlSession.selectList("models.search_model_paged", param);
	}

	public int countModelByKeyword(String keyword) {
	    return sqlSession.selectOne("models.count_model_by_keyword", keyword);
	}
	
}
