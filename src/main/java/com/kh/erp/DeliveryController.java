package com.kh.erp;

import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.propertyeditors.CustomDateEditor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.DeliveryDAO;
import dao.SaleorderDAO;
import path.ViewPathCall;
import vo.DeliveryVO;
import vo.SaleorderVO;

@Controller
public class DeliveryController {
    private String view = ViewPathCall.VIEW_DELIVERY;
    private DeliveryDAO deliveryDAO;
    private SaleorderDAO saleorderDAO;

    public DeliveryController(DeliveryDAO deliveryDAO, SaleorderDAO saleorderDAO) {
        this.deliveryDAO = deliveryDAO;
        this.saleorderDAO = saleorderDAO;
    }

    // 날짜 문자열(String) → Date 변환
    @InitBinder
    public void initBinder(WebDataBinder binder) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        dateFormat.setLenient(false);
        binder.registerCustomEditor(java.util.Date.class, new CustomDateEditor(dateFormat, false));
    }

    // 전체 리스트 출력
    @RequestMapping("/del_list.do")
    public String delList(Model model) {
        List<DeliveryVO> list = deliveryDAO.selectList();
        List<SaleorderVO> orderIdList = saleorderDAO.selectList();
        model.addAttribute("orderIdList", orderIdList);
        model.addAttribute("list", list);
        return view + "del_list.jsp";
    }

    // 배송 등록 처리 (등록 모달 form submit)
    @RequestMapping("/del_insert.do")
    public String delInsert(DeliveryVO vo) {
        // delivery_id 자동생성
        String maxDeliveryId = deliveryDAO.getMaxDeliveryId();
        int nextNum = 1;
        if (maxDeliveryId != null) {
            nextNum = Integer.parseInt(maxDeliveryId.replace("delivery_", "")) + 1;
        }
        String newDeliveryId = String.format("delivery_%03d", nextNum);

        // tracking_number 자동생성
        String maxTrackingNumber = deliveryDAO.getMaxTrackingNumber();
        int nextTrackNum = 1;
        if (maxTrackingNumber != null) {
            nextTrackNum = Integer.parseInt(maxTrackingNumber.replace("tracking_", "")) + 1;
        }
        String newTrackingNumber = String.format("tracking_%04d", nextTrackNum);

        // VO에 자동채번값 세팅
        vo.setDelivery_id(newDeliveryId);
        vo.setTracking_number(newTrackingNumber);

        deliveryDAO.insert(vo);
        return "redirect:/del_list.do";
    }

    // 삭제 (여러 개)
    @RequestMapping("/del_delete.do")
    public String delDelete(@RequestParam("ids") String ids) {
        if(ids != null && !ids.trim().isEmpty()) {
            String[] arr = ids.split(",");
            deliveryDAO.deleteByIds(arr);
        }
        return "redirect:/del_list.do";
    }

    // 배송 수정 처리 (수정 모달 form submit)
    @RequestMapping("/del_update.do")
    public String updateDelivery(
        @RequestParam String delivery_id,
        @RequestParam String order_id,
        @RequestParam String delivery_status,
        @RequestParam String shipment_type,
        @RequestParam String delivery_date,
        @RequestParam String tracking_number
    ) {
        Map<String, Object> param = new HashMap<>();
        param.put("delivery_id", delivery_id);
        param.put("order_id", order_id);
        param.put("delivery_status", delivery_status);
        param.put("shipment_type", shipment_type);
        param.put("delivery_date", delivery_date);
        param.put("tracking_number", tracking_number);

        deliveryDAO.update(param);
        return "redirect:/del_list.do";
    }

    // 상세 조회 (필요시)
    @RequestMapping("/delivery_detail.do")
    public String detail(@RequestParam String delivery_id, Model model) {
        DeliveryVO vo = deliveryDAO.selectById(delivery_id);
        model.addAttribute("vo", vo);
        return "delivery/detail.jsp";
    }
    
    @RequestMapping(value = "/delivery_detail_json.do", produces = "application/json; charset=UTF-8")
    @ResponseBody
    public DeliveryVO deliveryDetailJson(@RequestParam String delivery_id) {
        return deliveryDAO.selectById(delivery_id);
    }


}
