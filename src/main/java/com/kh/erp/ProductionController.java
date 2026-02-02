package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import dao.ProductionDAO;
import vo.AccessoryInventoryVO;
import vo.ProductionPlanVO;
import vo.ProductionVO;
import vo.QualityTestDetailVO;
import vo.QualityTestVO;
import vo.SaleorderVO;
import vo.SaleorderdetVO;

@Controller
public class ProductionController {
	ProductionDAO production_dao;
	private String view = path.ViewPathCall.VIEW_PRODUCTION;
	private String view_production = path.ViewPathCall.VIEW_PATH_PRODUCTIONS;
	public ProductionController(ProductionDAO production_dao) {
		this.production_dao = production_dao;
	}
	
	//생산계획 첫페이지
	
	@RequestMapping("/production_plan.do")
	public String productionPlan(Model model) {
		List<SaleorderVO> order_list = production_dao.selectOrderAll();
		model.addAttribute("order_list", order_list);
		return view + "production_plan.jsp";
	}
	
	@RequestMapping("/order_detail_for_plan.do")
	public String orderDetailForPlan(String order_id, Model model) {
		List<SaleorderdetVO> order_detail_list = production_dao.selectDetailAll(order_id);
		model.addAttribute("order_detail_list", order_detail_list);
		
		List<String> planned_model_ids = production_dao.getPlannedModelIds(order_id);
		model.addAttribute("planned_model_ids", planned_model_ids);
		return view + "order_detail_for_plan.jsp";
	}
	
	@RequestMapping("/plan_form.do")
	public String planForm(String order_id, String model_id, String order_ea, Model model) {
		model.addAttribute("order_id", order_id);
		model.addAttribute("model_id", model_id);
		model.addAttribute("order_ea", order_ea);
		return view + "plan_form.jsp";
	}
	
	@RequestMapping("/plan_insert.do")
	public String planInsert(ProductionPlanVO ppVO) {
		
		int res = production_dao.planInsert(ppVO);
			
		return "redirect:production_plan.do";
	}
	
	
	@RequestMapping("/production_main.do")
	public String ProductionMain(Model model) {
		List<ProductionPlanVO> planList = production_dao.selectFullyPlannedOrders();

	    for (ProductionPlanVO plan : planList) {
	        int planId = plan.getPlan_id();

	        // 생산 상태 중 '생산완료'가 아닌 게 있는지 체크
	        int notCompletedCount = production_dao.countNotCompletedProductions(planId);
	        plan.setAllProductionComplete(notCompletedCount == 0); // 전부 완료일 때만 true
	    }

	    model.addAttribute("planList", planList);
	    return view_production + "production_main.jsp";
	}
	
	@RequestMapping("/production_start_form.do")
	public String productionStartForm(int plan_id, Model model) {
	    // 필요한 기본 정보 가져오기 (모델, 계획정보 등)
		ProductionPlanVO plan = production_dao.selectPlanById(plan_id);
		System.out.println(plan.getModel_id());
	    model.addAttribute("plan", plan);

	    // 모델에 필요한 악세사리 목록 조회
	    List<AccessoryInventoryVO> accessories = production_dao.selectAccessoriesByModelId(plan.getModel_id());
	    model.addAttribute("accessories", accessories);

	    return view_production + "production_start_form.jsp";
	}
	
	@RequestMapping("/production_start.do")
	public String productionStart(ProductionVO productionVO) {
	    // 1. 생산 등록
	    production_dao.insertProduction(productionVO);
	    

	    // 2. 수주 상태 '생산중'으로 업데이트
	    production_dao.updateSalesStatusToProducing(productionVO.getPlan_id());


	    

	    return "redirect:production_main.do";
	}
	
	@RequestMapping("/production_insert.do")
	public String productionInsert(ProductionVO vo, Model model) {

	    String model_id = vo.getModel_id();
	    int production_ea = vo.getProduction_ea();

	    // 1. 해당 모델에 필요한 악세사리 리스트 조회
	    List<AccessoryInventoryVO> accessories = production_dao.selectAccessoriesByModelId(model_id);

	    // 2. 재고 부족 여부 확인
	    for (AccessoryInventoryVO acc : accessories) {
	        int current = acc.getAcc_amount();
	        int required = production_ea; // 악세사리 1개씩 소요

	        if (current < required) {
	            model.addAttribute("error", "[재고 부족] " + acc.getAccessories_name() + 
	                             " 필요 수량: " + required + "개, 현재고: " + current + "개");
	            model.addAttribute("plan", production_dao.selectPlanById(vo.getPlan_id()));
	            model.addAttribute("accessories", accessories);
	            return view_production + "production_start_form.jsp"; // 생산 중단 및 메시지 표시
	        }
	    }

	    // 3. 재고 차감
	    for (AccessoryInventoryVO acc : accessories) {
	        int updated = acc.getAcc_amount() - production_ea;
	        production_dao.updateAccessoryInventory(acc.getAccessories(), model_id, updated);
	    }

	    // 4. 생산 등록
	    int result = production_dao.insertProduction(vo);

	    // 5. 최근 등록된 production_id 가져오기
	    int production_id = production_dao.getLatestProductionId();

	    // 6. 품질검사 마스터 등록
	    QualityTestVO testVO = new QualityTestVO();
	    testVO.setProduction_id(production_id);
	    production_dao.insertQualityTest(testVO);

	    // 7. 품질검사 디테일 항목 세팅
	    int test_id = production_dao.getLatestTestId();
	    String[] itemNames = {
	        "기능", "전원", "외관", "포트", "팬", "메모리",
	        "스토리지", "CMOS", "조립", "포장"
	    };

	    for (String item : itemNames) {
	        QualityTestDetailVO detail = new QualityTestDetailVO();
	        detail.setTest_id(test_id);
	        detail.setTest_item_name(item);
	        detail.setTest_result("대기");
	        detail.setTest_ea(0);
	        production_dao.insertQualityTestDetail(detail);
	    }

	    return "redirect:production_main.do";
	}

	
	@RequestMapping("/production_update_form.do")
	public String productionUpdate(int plan_id, Model model) {
		ProductionVO production = production_dao.selectProductionByPlanId(plan_id);
		
		model.addAttribute("production", production);
		return view_production + "production_update_form.jsp";
	}
	
	@RequestMapping("/production_update.do")
	public String productionUpdate(ProductionVO production) {
		production_dao.updateProduction(production);
		ProductionPlanVO planVO = new ProductionPlanVO();
	    planVO.setPlan_id(production.getPlan_id());
	    planVO.setPlan_ea(production.getProduction_ea()); // 수량 동기화
	    planVO.setPlan_date(production.getProduction_date()); // 날짜 동기화
	    planVO.setRemark(production.getRemark()); // 비고 동기화

	    production_dao.updateProductionPlanFromProduction(planVO);
		return "redirect:production_main.do";
	}
	
	
	@RequestMapping("/production_list")
	public String productionList(Model model) {
		List<ProductionVO> list = production_dao.selectProductionList();
	    model.addAttribute("productionList", list);
	    return view_production + "production_list.jsp";
	}
	
	@RequestMapping("/quality_list.do")
	public String qualityList(Model model) {
	    List<QualityTestVO> list = production_dao.selectQualityList();
	    model.addAttribute("qualityList", list);
	    return view_production + "quality_list.jsp";
	}
	
	@RequestMapping("/quality_detail.do")
	public String qualityDetail(int test_id, Model model) {
	    QualityTestVO test = production_dao.selectTestById(test_id);
	    List<QualityTestDetailVO> details = production_dao.selectDetailByTestId(test_id);

	    model.addAttribute("test", test);
	    model.addAttribute("details", details);

	    return view_production + "quality_detail.jsp";
	}
	
	@RequestMapping("/update_test_result.do")
	public String updateTestDetail(
	    @RequestParam("test_id") int test_id,
	    @RequestParam("test_detail_idList") List<Integer> detailIds,
	    @RequestParam("test_resultList") List<String> results,
	    @RequestParam("test_eaList") List<Integer> testEas) {

	    boolean allPass = true;

	    for (int i = 0; i < detailIds.size(); i++) {
	        QualityTestDetailVO vo = new QualityTestDetailVO();
	        vo.setTest_id(test_id);
	        vo.setTest_detail_id(detailIds.get(i));
	        vo.setTest_result(results.get(i));
	        vo.setTest_ea(testEas.get(i));
	        production_dao.updateTestDetail(vo);

	        if (!"PASS".equals(results.get(i))) {
	            allPass = false;
	        }
	    }

	    if (allPass) {
	        production_dao.updateTestRemarkById(test_id, "검사완료");
	    }

	    // ✅ 해당 test_id의 production_id 조회
	    int production_id = production_dao.selectProductionIdByTestId(test_id);

	    // ✅ 그 production_id에 연결된 모든 test_id들 검사
	    List<QualityTestVO> tests = production_dao.selectTestsByProductionId(production_id);

	    boolean allTestPass = true;

	    for (QualityTestVO test : tests) {
	        List<QualityTestDetailVO> detailList = production_dao.selectDetailByTestId(test.getTest_id());
	        for (QualityTestDetailVO detail : detailList) {
	            if (!"PASS".equals(detail.getTest_result())) {
	                allTestPass = false;
	                break;
	            }
	        }
	        if (!allTestPass) break;
	    }

	    if (allTestPass) {
	        ProductionVO prodUpdate = new ProductionVO();
	        prodUpdate.setProduction_id(production_id);
	        prodUpdate.setQuality_status("완료");
	        production_dao.updateProductionQualityStatus(prodUpdate);
	        
	        int plan_id = production_dao.selectPlanIdByProductionId(production_id);
	        ProductionPlanVO planVO = new ProductionPlanVO();
	        planVO.setPlan_id(plan_id);
	        planVO.setQuality_status("완료");
	        production_dao.updatePlanQualityStatus(planVO);
	    }

	    return "redirect:quality_detail.do?test_id=" + test_id;
	}
	
	@RequestMapping("/complete_production.do")
	public String completeProduction(@RequestParam("plan_id") int plan_id) {
	    // 생산 상태 업데이트
	    ProductionVO vo = new ProductionVO();
	    vo.setPlan_id(plan_id);
	    vo.setStatus("생산완료");
	    production_dao.updateProductionStatus(vo);
	    
	    ProductionVO production = production_dao.selectProductionByPlanId(plan_id);
	    String model_id = production.getModel_id();
	    int ea = production.getProduction_ea();

	    // 현재 재고 수량 가져오기
	    int currentAmount = production_dao.selectInventoryAmountByModelId(model_id);

	    // 재고 업데이트
	    int updatedAmount = currentAmount + ea;
	    production_dao.updateInventoryAmount(model_id, updatedAmount);
	    
	    // 수주 상태도 '생산완료'로 업데이트
	    production_dao.updateOrderStatusToComplete(plan_id);

	    return "redirect:production_main.do";
	}
}
