package com.kh.erp;

import java.util.Date;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import dao.VisitsupportDAO;
import path.ViewPathCall;
import vo.VisitsupportVO;

@Controller
public class VisitsupportController {

    private final String view = ViewPathCall.VIEW_VISITSUPPORT;
    private final VisitsupportDAO visitsupportDAO;
    private final SqlSession sqlSession;

    public VisitsupportController(VisitsupportDAO visitsupportDAO, SqlSession sqlSession) {
        this.visitsupportDAO = visitsupportDAO;
        this.sqlSession = sqlSession;
    }

    @RequestMapping("/vis_list.do")
    public String vislist(Model model) {
        List<VisitsupportVO> list = visitsupportDAO.selectList();
        model.addAttribute("list", list);
        return view + "vis_list.jsp";
    }

    @RequestMapping(value = "/vis_form.do", method = RequestMethod.GET)
    public String showForm() {
        return view + "vis_form.jsp";
    }

    @RequestMapping(value = "/vis_form.do", method = RequestMethod.POST)
    public String insert(VisitsupportVO vo) {
        String nextId = sqlSession.selectOne("vis.getNextform_id");
        vo.setForm_id(nextId);
        vo.setReg_date(new Date());
        vo.setVisit_status("대기");  // ✅ 상태 기본값 설정
        visitsupportDAO.insert(vo);
        return "redirect:/vis_form.do";
    }


    // ✅ 방문완료 처리
    @RequestMapping("/visitComplete.do")
    public String completeVisit(@RequestParam(value = "formIds", required = false) List<String> formIds) {
        if (formIds != null && !formIds.isEmpty()) {
            for (String id : formIds) {
                visitsupportDAO.updateVisitStatus(id);
            }
        }
        return "redirect:/vis_list.do";
    }
}
