package com.kh.erp;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;


import dao.SalesDAO;
import path.ViewPathCall;
import vo.SalesVO;
import vo.User_employeesVO;

@Controller
public class SalesController {

	
	private String view = ViewPathCall.VIEW_SALESPATH;
	
	private SalesDAO salesDAO;
	
	public SalesController(SalesDAO salesDAO) {
		this.salesDAO = salesDAO;
	}
	
	//리스트 출력
	@RequestMapping("/sales_list.do")
	public String list(Model model) {
		List<SalesVO> list = salesDAO.selectList();
		
		model.addAttribute("list",list);
	
		//영업부서 조회
		List<User_employeesVO> userList = salesDAO.selectUserList();
		model.addAttribute("userList",userList);
		
		return view + "sales_list.jsp";
	}
	
	//검색기능
	@RequestMapping("/sales_search.do")
	public String sale_search(HttpServletRequest request, Model model) {
		Map<String, Object> map = new HashMap<String, Object>();
		
		String[] keys = {"user_id" , "user_name" , "business_name", "start_date" , "end_date","SalesColumn", "SalesOrder"};
		
		
		
		for(String key:keys) {
			
			String val = request.getParameter(key);
			
			if(val != null && !val.isEmpty()) {
				map.put(key, val);
				
			}
		}
		
		//수동으로 매핑 
		String column = request.getParameter("SalesColumn");
	    String order = request.getParameter("SalesOrder");

	    if (column != null && !column.isEmpty()) {
	        map.put("column", column);  
	    }

	    if (order != null && !order.isEmpty()) {
	        map.put("order", order);
	    }

	    //System.out.println("정렬 칼럼: " + column);
	    //System.out.println("정렬 순서: " + order);
		
		List<SalesVO> list = salesDAO.saleList(map);
		
		model.addAttribute("saleslist",list);
		return view + "sales_search.jsp";
		
		
		
	}

}
