package com.kh.erp;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import path.ViewPathCall;

@Controller
public class HomeController {
	
	private String view = ViewPathCall.VIEW_INDEX;
    // 홈페이지(메인 화면)
	@RequestMapping(value = {"/", "/index.do"})
	public String home() {
	    return view + "/index.jsp"; 
	}
}
