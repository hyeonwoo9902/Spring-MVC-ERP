package com.kh.erp;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.propertyeditors.CustomDateEditor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import dao.BtobDAO;
import dao.SaleorderDAO;
import dao.UserEmployeesDAO;
import path.ViewPathCall;
import vo.BtobVO;
import vo.SaleorderVO;
import vo.User_employeesVO;

@Controller
public class SaleorderController {
    private String view = ViewPathCall.VIEW_SALEORDER;
    private SaleorderDAO saleorderDAO;
    private UserEmployeesDAO userEmployeesDAO;
    private BtobDAO btobDAO;

    public SaleorderController(SaleorderDAO saleorderDAO, UserEmployeesDAO userEmployeesDAO, BtobDAO btobDAO) {
        this.saleorderDAO = saleorderDAO;
        this.userEmployeesDAO = userEmployeesDAO;
        this.btobDAO = btobDAO;
    }

    @RequestMapping("/saleorder_list.do")
    public String saleorderList(Model model) {
        List<SaleorderVO> saleorderList = saleorderDAO.selectList();
        List<User_employeesVO> userList = userEmployeesDAO.selectList();
        List<BtobVO> bizList = btobDAO.selectList();
        String nextOrderId = saleorderDAO.getNextOrderId();
        model.addAttribute("saleorderList", saleorderList);
        model.addAttribute("nextOrderId", nextOrderId);
        model.addAttribute("userList", userList);
        model.addAttribute("bizList", bizList);
        return view + "saleorder_list.jsp";
    }

    @RequestMapping(value="/saleorder_insert.do", method=RequestMethod.POST)
    public String saleorderInsert(SaleorderVO vo) {
        Integer maxIdNum = saleorderDAO.getNextOrderIdNum();
        int nextNum = (maxIdNum == null ? 1 : maxIdNum + 1);
        String newId = String.format("order_%03d", nextNum);
        vo.setOrder_id(newId);
        saleorderDAO.insert(vo);
        return "redirect:/saleorder_list.do";
    }

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        dateFormat.setLenient(false);
        binder.registerCustomEditor(Date.class, new CustomDateEditor(dateFormat, true));
    }

    @RequestMapping(value="/saleorder_update.do", method=RequestMethod.POST)
    public String saleorderUpdate(SaleorderVO vo) {
        saleorderDAO.updateSaleorder(vo);
        return "redirect:/saleorder_list.do";
    }

    @RequestMapping(value="/saleorder_delete.do", method=RequestMethod.POST)
    public String saleorderDelete(HttpServletRequest req) {
        String[] ids = req.getParameterValues("checked_id");
        if (ids != null) {
            for (String id : ids) {
                saleorderDAO.delete(id);
            }
        }
        return "redirect:/saleorder_list.do";
    }
}
