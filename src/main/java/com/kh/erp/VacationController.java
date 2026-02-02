package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import dao.UserEmployeesDAO;
import dao.VacationDAO;
import path.ViewPathCall;
import vo.User_employeesVO;
import vo.VacationVO;

@Controller
public class VacationController {

    private String view = ViewPathCall.VIEW_VACATIONLIST;
    private String form = ViewPathCall.VIEW_VACATIONFORM;

    private VacationDAO vacationDAO;
    private UserEmployeesDAO userEmployeesDAO;
 

    public VacationController(VacationDAO vacationDAO, UserEmployeesDAO userEmployeesDAO) {
        this.vacationDAO = vacationDAO;
        this.userEmployeesDAO = userEmployeesDAO;
    }

    @RequestMapping("/vac_list.do")
    public String vacationList(Model model) {
        List<VacationVO> list = vacationDAO.selectList();
        model.addAttribute("list", list);
        return view + "vac_list.jsp";
    }

    @RequestMapping("/vacation_form.do")
    public String vacationForm(@RequestParam(required = false) String user_id, Model model) {
        if (user_id != null && !user_id.trim().isEmpty()) {
            VacationVO vo = vacationDAO.selectByUserId(user_id);
            model.addAttribute("vo", vo);
        }

        List<User_employeesVO> userList = userEmployeesDAO.selectList();
        model.addAttribute("userList", userList);

        return view + "vacation_form.jsp";
    }

    @RequestMapping("/vacation_insert.do")
    public String vacationInsert(VacationVO vo) {
        vacationDAO.insert(vo);
        return "redirect:vac_list.do";
    }

    @RequestMapping("/vacation_update.do")
    public String vacationUpdate(VacationVO vo) {
        vacationDAO.update(vo);
        return "redirect:vac_list.do";
    }
    @RequestMapping("/vacation_delete.do")
    public String vacationDelete(@RequestParam("vacation_id") int vacation_id) {
        vacationDAO.delete(vacation_id); // DB에서 해당 휴가 삭제
        return "redirect:vac_list.do";
    }




}
