
package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import dao.PurchaseOrderDAO;
import path.ViewPathCall;
import vo.PurchaseOrderDetailVO;
import vo.PurchaseOrderVO;
import vo.PurchaseOrderViewVO;
import vo.PurchaseRequestDetailVO;
import vo.PurchaseRequestViewVO;
import wrapper.PurchaseOrderDetailForm;

@Controller
public class PurchaseOrderController {
   
   private String view = ViewPathCall.VIEW_PATH_PO;
   
   PurchaseOrderDAO po_dao;
   
   public PurchaseOrderController(PurchaseOrderDAO po_dao) {
      this.po_dao = po_dao;
   }
   
   @RequestMapping("/po_list.do")
   public String poList(Model model) {
      List<PurchaseOrderViewVO> poList = po_dao.selectPOList();
      model.addAttribute("poList", poList);
      return view + "po_list.jsp";
   }
   
   @RequestMapping("/list_for_po.do")
   public String listForPO(Model model) {
      List<PurchaseRequestViewVO>prList = po_dao.selectPRList();
      model.addAttribute("prList", prList);
      return view + "pr_list_for_po.jsp";
   }
   
   @RequestMapping("/create_po_form.do")
   public String createPOForm(Model model, int pr_idx) {
      List<PurchaseRequestDetailVO> prDetail = po_dao.selectPRDetail(pr_idx);
      
      model.addAttribute("prDetail", prDetail);
      
      return view + "create_po_form.jsp";
   }
   
   @RequestMapping("/insert_po.do")
    @Transactional(rollbackFor = Exception.class)
    public String insertPO(PurchaseOrderVO vo,
                           @ModelAttribute PurchaseOrderDetailForm poForm,
                           RedirectAttributes ra) {

        List<PurchaseOrderDetailVO> details = poForm.getDetailList();
        if (details == null || details.isEmpty()) {
            ra.addFlashAttribute("error", "상세가 없습니다.");
            return "redirect:list_for_po.do";
        }

        // 1) PO insert → 매퍼(selectKey)에서 vo.po_idx 바인딩됨
        po_dao.insertPO(vo);
        int po_idx = vo.getPo_idx();
        int pr_idx = vo.getPr_idx();

        // 2) Detail insert
        for (PurchaseOrderDetailVO d : details) {
            if (d.getAmount() <= 0) {
                throw new IllegalArgumentException("수량이 0 이하입니다.");
            }
            if (d.getCost() < 0) {
                throw new IllegalArgumentException("단가가 음수입니다.");
            }

            d.setPo_idx(po_idx);
            long tp = (long) d.getCost() * (long) d.getAmount(); // (int overflow 방지)
            if (tp > Integer.MAX_VALUE) {
                throw new IllegalArgumentException("총액이 허용 범위를 초과합니다.");
            }
            d.setTotal_price((int) tp);

            po_dao.insertPODetail(d); // DAO/매퍼는 parameterType=vo.PurchaseOrderDetailVO
        }

        // 3) PR 상태 업데이트
        po_dao.updatePRStatus(pr_idx);

        ra.addFlashAttribute("msg", "발주 등록 완료");
        return "redirect:po_list.do";
    }
   
   @RequestMapping("/po_approve.do")
   public String poApprove(@RequestParam("po_idx") List<Integer> po_idx) {
      
      
      
      for(int po_idxs : po_idx) {
         po_dao.updatePOStatus(po_idxs);
         // 2. 상세 항목 불러오기
           List<PurchaseOrderDetailVO> detailList = po_dao.selectPODetailList(po_idxs);

           // 3. 항목별 실입고 반영
           for (PurchaseOrderDetailVO detail : detailList) {
               String id = detail.getModel_id();
               int qty = detail.getAmount();

               if (id.startsWith("mod_")) {
                   po_dao.updateModelInventory(id, qty); // INVENTORY.amount += qty
               } else if (id.startsWith("acc_")) {
                   po_dao.updateAccessoryInventory(id, qty); // ACCESSORIES_INVENTORY.acc_amount += qty
               }
           }
      }
      
      //pr_status도 처리됨으로 바꿔야 함
      return "redirect:/po_list.do";
   }
}

