package com.kh.erp;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.BtobDAO;
import path.ViewPathCall;
import vo.BtobVO;
import vo.User_employeesVO;

@Controller
public class BtobController {
    private BtobDAO btobDAO;
    private String view = ViewPathCall.VIEW_PATH_BTOB;

    public BtobController(BtobDAO btobDAO) {
        this.btobDAO = btobDAO;
    }

    //거래처 목록 조회
    @RequestMapping("/btob_list.do")
    public String list(HttpServletRequest request, Model model) {
        List<BtobVO> list = btobDAO.selectList();
        request.setAttribute("btoblist", list);
     
        // ✅ 사용자 목록 조회 (DAO에 맞게 호출)
        List<User_employeesVO> userList = btobDAO.selectUserList(); // ← 사용자 목록 가져오는 메서드
        model.addAttribute("userList", userList);
        
        return view + "btob_list.jsp";
    }

    //거래처 등록 처리
    @RequestMapping("/btob_insert.do")
    @ResponseBody
    public String insert(BtobVO vo) {
    	
    	String rawNum = vo.getBusiness_num().replaceAll("[^0-9]", ""); // 전화번호 에서 숫자만 추출
    	
    	if(rawNum.length() == 11) {
    		vo.setBusiness_num(rawNum.replaceFirst("(\\d{3})(\\d{4})(\\d{4})", "$1-$2-$3"));
    		//전화번호 11자리인 경우 01012345678 --> 010-1234-5678
    	}
    	
        int res = btobDAO.insert(vo);
        return String.format("[{\"result\":\"%s\"}]", res > 0 ? "yes" : "no");
    }

    //거래처 수정 처리
    @RequestMapping("/btob_update.do")
    @ResponseBody
    public String update(BtobVO vo) {
    	
    	String rawNum =vo.getBusiness_num().replaceAll("[^0-9]", "");

    	 if (rawNum.length() == 11) {
             vo.setBusiness_num(rawNum.replaceFirst("(\\d{3})(\\d{4})(\\d{4})", "$1-$2-$3"));
         }
    	
        int res = btobDAO.update(vo);
        return String.format("[{\"result\":\"%s\"}]", res > 0 ? "yes" : "no");
    }

    //거래처 삭제
    @RequestMapping("/btob_delete.do")
    @ResponseBody
    public String delete(@RequestParam("business_id") String business_id) {
        

    	
    	
    	int res = btobDAO.delete(business_id);
        
    	return String.format("[{\"result\":\"%s\"}]", res > 0 ? "yes" : "no");
    }

    //단일 거래처 조회
    @RequestMapping("/btob_one.do")
    @ResponseBody
    public BtobVO selectOne(@RequestParam("business_id") String business_id) {
        return btobDAO.selectOne(business_id);
    }
    
    //검색기능
    @RequestMapping("/btob_search.do")
    public String btobSearch(HttpServletRequest request, Model model) {
    	Map<String, Object> map = new HashMap<String, Object>();
    	
    	
    	
    	String[] keys = {"business_id" , "user_id" , "business_name" , "business_user",
    				"business_part" , "business_addr" , "business_num" , "business_deal",
    				"business_country" , "business_start" , "remark"
    			};
    	
    	
    		for(String key:keys) {
    			String val = request.getParameter(key);
    			
    			
    			
    			if(val != null && !val.isEmpty()) {
    				map.put(key, val);
    				
    			}
    		}
    		
    		List<BtobVO> list = btobDAO.searchList(map);
    	
    		
    		model.addAttribute("btoblist",list);
    		return view + "btob_search.jsp";
    		
    	}
    }

