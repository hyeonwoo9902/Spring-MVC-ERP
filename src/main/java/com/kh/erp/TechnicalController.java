package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import dao.TechnicalDAO;
import path.ViewPathCall;
import vo.TechnicalVO;

@Controller
public class TechnicalController {
	
	private String view = ViewPathCall.VIEW_TECHNICAL;
    private TechnicalDAO technicalDAO;
	public TechnicalController(TechnicalDAO technicalDAO) {
		this.technicalDAO = technicalDAO;
	}
	
	
	@RequestMapping("/tec_list.do")
	public String technicalList(Model model) {
		List<TechnicalVO> list = technicalDAO.selectList();
		model.addAttribute("list", list);
		return view + "tec_list.jsp";
	}
	
	
}


















