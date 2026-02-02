package com.kh.erp;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import dao.Emc_listDAO;
import path.ViewPathCall;
import vo.Emc_listVO;

@Controller
public class Emc_listController {
    
    private String view = ViewPathCall.VIEW_EMCLIST;
    private Emc_listDAO emclistdao;

    public Emc_listController(Emc_listDAO emclistdao) {
        this.emclistdao = emclistdao;
    }

    // 목록 조회
    @RequestMapping("/emc_list.do")
    public String emclist(Model model) {
        List<Emc_listVO> list = emclistdao.selectList();
        model.addAttribute("list", list);
        return view + "emc_list.jsp";
    }

    // 등록 페이지 이동
    @RequestMapping("/emc_insertform.do")
    public String insertForm() {
        return view + "emc_form.jsp";
    }

    // 등록 처리
    @RequestMapping("/emc_insert.do")
    public String insert(Emc_listVO vo) {
        emclistdao.insert(vo);
        return "redirect:emc_list.do";
    }

    // 수정 페이지 이동
    @RequestMapping("/emc_editform.do")
    public String editForm(@RequestParam("user_id") String userId, Model model) {
        Emc_listVO vo = emclistdao.selectOne(userId);
        model.addAttribute("vo", vo);
        return view + "emc_form.jsp";
    }

    // 수정 처리
    @RequestMapping("/emc_update.do")
    public String update(Emc_listVO vo) {
        emclistdao.update(vo);
        return "redirect:emc_list.do";
    }

    // 삭제 처리
    @RequestMapping("/emc_delete.do")
    public String delete(@RequestParam("user_id") String userId) {
        emclistdao.delete(userId);
        return "redirect:emc_list.do";
    }
}
