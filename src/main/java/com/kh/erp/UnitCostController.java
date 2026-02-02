package com.kh.erp;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.BtobDAO;
import dao.UnitCostDAO;
import path.ViewPathCall;
import vo.AccInfoViewVO;
import vo.BtobVO;
import vo.ModelInfoViewVO;
import vo.PurchaseCostViewVO;
import vo.UnitCostVO;
import vo.User_employeesVO;
import wrapper.UnitCostForm;


@Controller
public class UnitCostController {
	private String view = ViewPathCall.VIEW_PATH_UNITCOST;

	private UnitCostDAO unit_dao;
	private BtobDAO btob_dao;
	
	public UnitCostController(UnitCostDAO unit_dao, BtobDAO btob_dao) {
		this.unit_dao = unit_dao;
		this.btob_dao = btob_dao;
	}

	//단가 첫 페이지
	@RequestMapping("/pr_cost.do")
	public String prCost(Model model) {
		List<PurchaseCostViewVO> vw_cost = unit_dao.selectCostView();
		List<PurchaseCostViewVO> vw_acc_cost = unit_dao.selectAccCostView();
		model.addAttribute("vw_cost", vw_cost);
		model.addAttribute("vw_acc_cost", vw_acc_cost);
		return view + "pr_cost.jsp";
	}

	//구매 단가 팝업창
	@RequestMapping("/cost_pop.do")
	public String costPop(Model model, String values,String page) {
		int pageSize =10;
		int currentPage=1;
		
		// page 파라미터가 넘어왔을 때 숫자면 파싱
	    if (page != null && page.matches("\\d+")) {
	        currentPage = Integer.parseInt(page);
	    }

	    int startRow = (currentPage - 1) * pageSize + 1;
	    int endRow = currentPage * pageSize;

	    Map<String, Integer> range = new HashMap<>();
	    range.put("startRow", startRow);
	    range.put("endRow", endRow);
	    
		List<ModelInfoViewVO> modelInfo = unit_dao.selectModelListByRange(range);
		
		//전체 모델 수 조회
	    int totalCount = unit_dao.getModelCount();
	    int totalPage = (int) Math.ceil((double) totalCount / pageSize);
	    
		model.addAttribute("modelInfo", modelInfo);
		model.addAttribute("totalPage", totalPage);
	    model.addAttribute("currentPage", currentPage);
	    
		return view + "cost_pop.jsp";
	}
	//악세 팝업
	@RequestMapping("/acc_pop.do")
	public String accPop(Model model, String values,String page) {
		
		int pageSize = 10;
	    int currentPage = 1;

	    if (page != null && page.matches("\\d+")) {
	        currentPage = Integer.parseInt(page);
	    }

	    int startRow = (currentPage - 1) * pageSize + 1;
	    int endRow = currentPage * pageSize;

	    Map<String, Integer> range = new HashMap<>();
	    range.put("startRow", startRow);
	    range.put("endRow", endRow);

	    List<AccInfoViewVO> accInfo = unit_dao.selectAccListByRange(range); // 페이징 메서드 필요
	    int totalCount = unit_dao.getAccCount(); // 전체 수
	    int totalPage = (int) Math.ceil((double) totalCount / pageSize);

	    model.addAttribute("acc_info", accInfo);
	    model.addAttribute("currentPage", currentPage);
	    model.addAttribute("totalPage", totalPage);

	    return view + "acc_pop.jsp";
	}
	@RequestMapping("/search_acc.do")
	public String searchAcc(Model model, String search_text, String sel_type ,Integer page) {
		int perPage = 10;
		int currentPage = (page == null || page < 1) ? 1 : page;

		int startRow = (currentPage - 1) * perPage + 1;
		int endRow = startRow + perPage - 1;

		Map<String, Object> map = new HashMap<>();
		map.put("search_text", search_text);
		map.put("sel_type", sel_type);
		map.put("startRow", startRow);
		map.put("endRow", endRow);

		List<AccInfoViewVO> accInfo = unit_dao.searchAccPage(map);
		int totalCount = unit_dao.searchAccTotalCount(map);
		int totalPage = (int) Math.ceil((double) totalCount / perPage);

		model.addAttribute("acc_info", accInfo);
		model.addAttribute("currentPage", currentPage);
		model.addAttribute("totalPage", totalPage);

		return view + "acc_list_search.jsp";
	}

	//ajax 모델 리스트 검색
	@RequestMapping("/search_model.do")
	public String searchModel(Model model,String search_text, String sel_type,int page) {
		
		int pageSize = 10;
		int startRow = (page - 1) * pageSize + 1;
		int endRow = page * pageSize;

		//  페이징 + 검색 파라미터 같이 보냄
		Map<String, Object> map = new HashMap<>();
		map.put("search_text", search_text);
		map.put("sel_type", sel_type);
		map.put("startRow", startRow);
		map.put("endRow", endRow);

		// ✅ 페이징된 목록 조회 (DAO에 해당 메서드 필요)
		List<ModelInfoViewVO> model_info = unit_dao.searchModelPaging(map);
		int totalCount = unit_dao.getSearchModelCount(map);
		int totalPage = (int) Math.ceil((double) totalCount / pageSize);

		model.addAttribute("model_info", model_info);
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPage", totalPage);

		return view + "model_list_search.jsp";
	}

	@RequestMapping("/upd_ins_cost.do")
	@ResponseBody
	public String updInsCost(@ModelAttribute UnitCostForm form, HttpSession session) {
		User_employeesVO loginUser = (User_employeesVO) session.getAttribute("loginUser");
		List<UnitCostVO> updateList = form.getUpdateList();
		List<UnitCostVO> insertList = form.getInsertList();

		int updatedCount = 0;
		int insertedCount = 0;

		// 🔄 수정 처리
		if (updateList != null) {
			for (UnitCostVO vo : updateList) {
				UnitCostVO old = unit_dao.selectCostByIdx(vo.getCost_idx());
				if (old != null) {
					boolean changed = false;

					if (!equalsOrNull(old.getModel_id(), vo.getModel_id())) changed = true;
					if (!equalsOrNull(old.getBusiness_id(), vo.getBusiness_id())) changed = true;
					if (!equalsOrNull(old.getUnit(), vo.getUnit())) changed = true;
					if (!equalsOrNull(old.getProcurement(), vo.getProcurement())) changed = true;
					if (!equalsOrNull(old.getCurrency(), vo.getCurrency())) changed = true;
					if (old.getCost() != vo.getCost()) changed = true;

					if (changed) {
						vo.setUser_id(loginUser.getUser_id());
						int res = unit_dao.updateCostOne(vo);
						if (res > 0) updatedCount++;
					}
				}
			}
		}

		// ➕ 신규 처리
		if (insertList != null) {
			for (UnitCostVO vo : insertList) {
				vo.setCost_idx(unit_dao.selectSeqCostIdx());
				vo.setUser_id(loginUser.getUser_id());
				int res = unit_dao.insertCostOne(vo);
				if (res > 0) insertedCount++;
			}
		}

		return (updatedCount > 0 || insertedCount > 0) ? "succ" : "fail";
	}

	private boolean equalsOrNull(String a, String b) {
		if (a == null && b == null) return true;
		if (a == null || b == null) return false;
		return a.equals(b);
	}

	@RequestMapping("/upd_ins_acc_cost.do")
	@ResponseBody
	public String updInsAccCost(@ModelAttribute UnitCostForm form, HttpSession session) {
		User_employeesVO loginUser = (User_employeesVO) session.getAttribute("loginUser");
		List<UnitCostVO> updateList = form.getUpdateList();
		List<UnitCostVO> insertList = form.getInsertList();

		int updatedCount = 0;
		int insertedCount = 0;

		// 🔄 수정 처리 (악세사리)
		if (updateList != null) {
			for (UnitCostVO vo : updateList) {
				UnitCostVO old = unit_dao.selectCostByIdx(vo.getCost_idx());
				if (old != null) {
					boolean changed = false;

					if (!equalsOrNull(old.getModel_id(), vo.getModel_id())) changed = true;
					if (!equalsOrNull(old.getBusiness_id(), vo.getBusiness_id())) changed = true;
					if (!equalsOrNull(old.getUnit(), vo.getUnit())) changed = true;
					if (!equalsOrNull(old.getProcurement(), vo.getProcurement())) changed = true;
					if (!equalsOrNull(old.getCurrency(), vo.getCurrency())) changed = true;
					if (old.getCost() != vo.getCost()) changed = true;

					if (changed) {
						vo.setUser_id(loginUser.getUser_id());
						int res = unit_dao.updateCostOne(vo); // 단일 업데이트
						if (res > 0) updatedCount++;
					}
				}
			}
		}

		// ➕ 신규 처리 (악세사리)
		if (insertList != null) {
			for (UnitCostVO vo : insertList) {
				vo.setCost_idx(unit_dao.selectSeqCostIdx());
				vo.setUser_id(loginUser.getUser_id());
				int res = unit_dao.insertCostOne(vo); // 단일 인서트
				if (res > 0) insertedCount++;
			}
		}

		return (updatedCount > 0 || insertedCount > 0) ? "succ" : "fail";
	}

	@RequestMapping("/search_cost.do")
	public String searchCost(@RequestParam Map<String, String> paramMap, Model model) {
		String status = paramMap.get("status"); // model or acc
		// 디버깅
		System.out.println("탭 상태: " + status);

		boolean allEmpty = true;
		for (String key : paramMap.keySet()) {
			if (paramMap.get(key) != null && !paramMap.get(key).trim().isEmpty() && !key.equals("status")) {
				allEmpty = false;
				break;
			}
		}

		if (allEmpty) {
			if ("acc".equals(status)) {
				model.addAttribute("vw_cost", unit_dao.selectAccCostView());
			} else {
				model.addAttribute("vw_cost", unit_dao.selectCostView());
			}
		} else {
			if ("acc".equals(status)) {
				model.addAttribute("vw_cost", unit_dao.searchAccCostByConditions(paramMap));
			} else {
				model.addAttribute("vw_cost", unit_dao.searchPrCostByConditions(paramMap));
			}
		}

		return view + "pr_cost_list.jsp";
	}

	@RequestMapping("/business_pop.do")
	public String selectBusiness(Model model) {
		List<BtobVO> btobList = btob_dao.selectPurchaseList();
		model.addAttribute("btobList", btobList);
		return view + "business_pop.jsp";
	}

	

}
