package com.kh.erp;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.PurchaseRequestDAO;
import path.ViewPathCall;
import vo.PurchaseCostViewVO;
import vo.PurchaseRequestDetailVO;
import vo.PurchaseRequestVO;
import vo.PurchaseRequestViewVO;
import wrapper.PurchaseRequestDetailForm;

@Controller
public class PurchaseRequestController {
	
	private String view = ViewPathCall.VIEW_PATH_PR;
	
	PurchaseRequestDAO pr_dao;
	public PurchaseRequestController(PurchaseRequestDAO pr_dao) {
		this.pr_dao = pr_dao;
	}
	
	
	//pr 페이지 db 조회 후 화면 이동
	@RequestMapping("/pr_list.do")
	public String purchaseOrderList(Model model) {
		List<PurchaseRequestViewVO> prList = pr_dao.selectPRList();
		model.addAttribute("prList", prList);
		return view + "pr.jsp";
	}
	
	//구매요청서 작성 페이지
	@RequestMapping("/create_pr_form.do")
	public String createPRForm() {
		return view + "create_pr_form.jsp";
	}
	
	
	
	//ajax 단가 삭제
	@RequestMapping("/delete_cost.do")
	@ResponseBody
	public String deleteCost(@RequestParam("costIdxList") List<String> costIdxList) {
		int res = pr_dao.deleteCost(costIdxList);
		String result = "fail";
		if(res != 0) {
			result = "succ";
			return result;
		}
		return result;
	}
	
	
	
	//단가 선택 팝업
	@RequestMapping("/pr_select_pop.do")
	public String prSelectPop(Model model) {
		List<PurchaseCostViewVO> prCostViewList = pr_dao.selectCostView();
		model.addAttribute("prCostViewList", prCostViewList);
		return view + "pr_select_pop.jsp";
	}
	
	//단가 검색
	@RequestMapping("/search_select.do")
	public String searchSelect(Model model,
	                           @RequestParam String search_text,
	                           @RequestParam(required = false) String type) {
	    List<PurchaseCostViewVO> prCostViewList = pr_dao.searchPrCost(search_text, type);
	    model.addAttribute("prCostViewList", prCostViewList);
	    return view + "cost_list.jsp";
	}
	
	//구매 요청서 입력
	@RequestMapping("/insert_pr.do")
	@ResponseBody
	public String insertPr(PurchaseRequestVO prVO) {
		String result = "fail";
		if(prVO != null) {
			int res = pr_dao.insertPR(prVO);
			if(res != 0) {
				result = "succ";
				return String.format("[{'result':'%s','pr_idx':'%d'}]", result, prVO.getPr_idx());
			}
		}
		return result;
	}
	
	//구매 요청 세부
	@RequestMapping("/insert_pr_detail.do")
	@ResponseBody
	public String insertPrDetail(@ModelAttribute PurchaseRequestDetailForm form, Integer pr_idx) {
		List<PurchaseRequestDetailVO> prDetailList = form.getInsertList();
		
		
		String result = "fail";
		if(prDetailList != null) {
			for(PurchaseRequestDetailVO vo : prDetailList) {
				int res = pr_dao.insertPrDetail(vo, pr_idx);
				if(res == 0) {
					result = "fail";
					return result;
				}
			}
			result = "succ";
		}
		return result;
	}
	
	//검색
	@RequestMapping("/search_pr_list.do")
	public String searchPrList(@RequestParam Map<String, String> paramMap, Model model) {

	    // 디버깅용
	    System.out.println("검색 파라미터: " + paramMap);

	    // 값이 하나라도 있는지 체크
	    boolean allEmpty = true;
	    for (String key : paramMap.keySet()) {
	        String value = paramMap.get(key);
	        if (value != null && !value.trim().isEmpty()) {
	            allEmpty = false;
	            break;
	        }
	    }

	    if (allEmpty) {
	        // 아무 값도 없으면 전체 리스트
	        List<PurchaseRequestViewVO> prList = pr_dao.selectPRList();
	        model.addAttribute("prList", prList);
	    } else {
	        // 값이 있으면 조건검색
	        List<PurchaseRequestViewVO> prList = pr_dao.searchPrListByConditions(paramMap);
	        model.addAttribute("prList", prList);
	    }

	    // 테이블 body 영역만 리턴 (include 영역)
	    return view + "pr_search_list.jsp";
	}
	
	@RequestMapping("/view_pr_detail.do")
	public String prDetail(Model model, int pr_idx) {
		List<PurchaseRequestDetailVO> prDetailList = pr_dao.selectPRDetail(pr_idx);
		int dept_num = pr_dao.selectDeptNum(pr_idx);
		String dept_name = pr_dao.selectDeptName(dept_num);
		String user_name = pr_dao.selectUserName(pr_idx);
		model.addAttribute("prDetail", prDetailList);
		model.addAttribute("dept_name", dept_name);
		model.addAttribute("user_name", user_name);
		return view + "pr_detail.jsp";
	}
}
