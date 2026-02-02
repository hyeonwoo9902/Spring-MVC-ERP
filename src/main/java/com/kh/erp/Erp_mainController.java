package com.kh.erp;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import path.ViewPathCall;

@Controller
public class Erp_mainController {

	private  String view = ViewPathCall.VIEW_ErpMain;
	private  String view1 = ViewPathCall.VIEW_UserMain;
	private  String view2 = ViewPathCall.VIEW_ProMain;
	private  String view3 = ViewPathCall.VIEW_SellMain;
	private  String view4 = ViewPathCall.VIEW_TechMain;
	private  String view5 = ViewPathCall.VIEW_SaleMain;
	
	@RequestMapping("/erp_main.do")
	public String erpmain() {
		return view + "/erp_main.jsp";
	}
	
	@RequestMapping("/user_main.do")
	public String usermain() {
		return view1  + "/user_main.jsp";
	}
	
	@RequestMapping("/pro_main.do")
	public String promain() {
		return view2 + "/product_main.jsp";
	}
	
	@RequestMapping("/sell_main.do")
	public String sell() {
		return view3 + "/sell_main.jsp";
	}
	@RequestMapping("/tech_main.do")
	public String tech() {
		return view4 + "/tech_main.jsp";
	}
	@RequestMapping("/sale_main.do")
	public String sale() {
		return view5 + "/sale_main.jsp";
	}
	
}
