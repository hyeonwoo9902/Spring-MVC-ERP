package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import dao.SaleorderdetDAO;
import vo.SaleorderdetVO;
import vo.UnitCostVO;

@Controller
public class SaleorderdetController {
    private String view = "/WEB-INF/views/saleorder/";
    private SaleorderdetDAO saleorderdetDAO;

    public SaleorderdetController(SaleorderdetDAO saleorderdetDAO) {
        this.saleorderdetDAO = saleorderdetDAO;
    }

    // order_id별 상세 목록 조회 + 모델별 코스트도 같이 조회
    @RequestMapping("/saleorderdet_list.do")
    public String saleorderdetList(
            @RequestParam("order_id") String order_id,
            Model model) {
        List<SaleorderdetVO> list = saleorderdetDAO.selectAllByOrderId(order_id);
        List<UnitCostVO> modelCostList = saleorderdetDAO.selectAllModelCost();
        model.addAttribute("saleorderdetList", list);
        model.addAttribute("order_id", order_id);
        model.addAttribute("modelCostList", modelCostList);
        return view + "saleorderdet.jsp";
    }

    // 등록 (detail_id는 시퀀스 자동)
    @RequestMapping(value = "/saleorderdet_insert.do", method = RequestMethod.POST)
    public String saleorderdetInsert(SaleorderdetVO vo) {
        if(vo.getModel_id() == null || vo.getModel_id().trim().isEmpty()) {
            throw new RuntimeException("모델ID가 누락되었습니다!");
        }
        saleorderdetDAO.insert(vo);
        return "redirect:/saleorderdet_list.do?order_id=" + vo.getOrder_id();
    }
    // detail_ids로 여러 행 삭제
    @RequestMapping("/saleorderdet_delete.do")
    public String saleorderdetDelete(
            @RequestParam("detail_ids") List<Integer> detailIds,
            @RequestParam("order_id") String orderId,
            RedirectAttributes ra) {
        // 1. 실제 삭제 처리
        saleorderdetDAO.deleteDetails(detailIds);

        // 2. 삭제 후 메시지/리스트로 리다이렉트
        ra.addAttribute("order_id", orderId);
        return "redirect:saleorderdet_list.do";
    }

}
