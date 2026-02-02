package com.kh.erp;

import java.sql.Date;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.propertyeditors.CustomDateEditor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import dao.QaDAO;
import dao.UnitCostDAO;
import dao.UserEmployeesDAO;
import path.ViewPathCall;
import vo.QaVO;
import vo.UnitCostVO;
import vo.User_employeesVO;

@Controller
public class QaController {
    private String view = ViewPathCall.VIEW_QA;
    private QaDAO qaDAO;
    private UserEmployeesDAO userEmployeesDAO;

    public QaController(QaDAO qaDAO, UserEmployeesDAO userEmployeesDAO) {
        this.qaDAO = qaDAO;
        this.userEmployeesDAO = userEmployeesDAO;
    }
    
    @InitBinder
    public void initBinder(WebDataBinder binder) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        dateFormat.setLenient(false);
        binder.registerCustomEditor(java.util.Date.class, new CustomDateEditor(dateFormat, true));
    }

    // QA 전체 목록
    @RequestMapping(value = "/qa_list.do", method = RequestMethod.GET)
    public String qaList(Model model) {
        List<QaVO> list = qaDAO.selectList();

        // 부서 40번만 필터링
        List<User_employeesVO> allUsers = userEmployeesDAO.selectList();
        List<User_employeesVO> list40 = new ArrayList<>();
        List<UnitCostVO> modelList = qaDAO.selectModelList();
        for (User_employeesVO u : allUsers) {
            if (u.getDepartment_id() == 40) {
                list40.add(u);
            }
        }
        model.addAttribute("userList", list40);
        model.addAttribute("modelList", modelList);
        model.addAttribute("list", list);
        return view + "qa_list.jsp";
    }

    // 등록
    @RequestMapping(value = "/qa/insert.do", method = RequestMethod.POST)
    public String insert(
            @ModelAttribute QaVO vo,
            @RequestParam(required = false) String test_date) {
        if (test_date != null && !test_date.isEmpty()) {
            vo.setTest_date(Date.valueOf(test_date));
        }
        qaDAO.insert(vo);
        return "redirect:/qa_list.do";
    }

    // 수정
    @RequestMapping(value = "/qa/update.do", method = RequestMethod.POST)
    public String update(
            @ModelAttribute QaVO vo,
            @RequestParam(required = false) String test_date) {
        if (test_date != null && !test_date.isEmpty()) {
            vo.setTest_date(Date.valueOf(test_date));
        }
        qaDAO.update(vo);
        return "redirect:/qa_list.do";
    }

    // 삭제 (다중)
    @RequestMapping(value = "/qa/delete.do", method = RequestMethod.POST)
    public String delete(@RequestParam("qa_id_list") List<String> qaIdList) {
        qaDAO.deleteList(qaIdList);
        return "redirect:/qa_list.do";
    }
}
