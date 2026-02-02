package dao;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;

import vo.AccInvenForMaterialVO;
import vo.MaterialInventoryVO;
import vo.MaterialStatusVO;

public class MaterialDAO {
	SqlSession sqlSession;
	public MaterialDAO(SqlSession sqlSession) {
		this.sqlSession = sqlSession;
	}
	
	public List<MaterialStatusVO> selectMaterialAll(){
		return sqlSession.selectList("m.material_all");
	}
	
	public List<MaterialStatusVO> searchMaterial(String keyword) {
	    return sqlSession.selectList("m.search_material", keyword);
	}
	
	public List<AccInvenForMaterialVO> findAllAccessoryInventory() {
        return sqlSession.selectList("m.findAllAccessoryInventory");
    }

    // ✅ 삽입
    public int saveAccessoryInventory(AccInvenForMaterialVO vo) {
        return sqlSession.insert("m.saveAccessoryInventory", vo);
    }

    // ✅ 수정
    public int updateAccessoryInventoryById(AccInvenForMaterialVO vo) {
        return sqlSession.update("m.updateAccessoryInventoryById", vo);
    }

    // ✅ 삭제
    public int deleteAccessoryInventoryByKey(Map<String, String> key) {
        return sqlSession.delete("m.deleteAccessoryInventoryByKey", key);
    }
    
    public boolean existsByModelId(String model_id) {
        Integer count = sqlSession.selectOne("m.checkExistById", model_id);
        return count != null && count > 0;
    }
    
    public boolean existsByAccessoryId(String accessories_id) {
        Integer count = sqlSession.selectOne("m.checkExistByIdAcc", accessories_id);
        return count != null && count > 0;
    }
    
    public List<MaterialInventoryVO> findAllModelInventory() {
        return sqlSession.selectList("m.findAllModelInventory");
    }

    // ✅ 삽입
    public int saveModelInventory(MaterialInventoryVO vo) {
        return sqlSession.insert("m.saveModelInventory", vo);
    }

    // ✅ 수정
    public int updateModelInventoryById(MaterialInventoryVO vo) {
        return sqlSession.update("m.updateModelInventoryById", vo);
    }

    // ✅ 삭제
    public int deleteModelInventoryByKey(Map<String, String> key) {
        return sqlSession.delete("m.deleteModelInventoryByKey", key);
    }
}
