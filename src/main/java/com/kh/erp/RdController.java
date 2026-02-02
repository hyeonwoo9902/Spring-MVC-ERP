package com.kh.erp;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import dao.RdDAO;
import dao.UserEmployeesDAO;
import path.ViewPathCall;
import vo.RdVO;
import vo.User_employeesVO;

@Controller
public class RdController {

    private final String view = ViewPathCall.VIEW_RDLIST; // "/WEB-INF/views/rd/"
    private final RdDAO rddao;
    private final UserEmployeesDAO userEmployeesdao;
    private final SqlSession sqlSession;

    public RdController(RdDAO rddao, UserEmployeesDAO userEmployeesdao, SqlSession sqlSession) {
        this.rddao = rddao;
        this.userEmployeesdao = userEmployeesdao;
        this.sqlSession = sqlSession;
    }

    // 전체 목록
    @RequestMapping("/rd_list.do")
    public String rdList(Model model) {
        List<RdVO> list = rddao.selectList();
        model.addAttribute("list", list);
        return view + "rd_list.jsp";
    }

    // 신규 등록/수정 폼 (researchId 없으면 등록, 있으면 수정)
    @RequestMapping(value = "/rdform.do", method = RequestMethod.GET)
    public String rdForm(@RequestParam(value = "researchId", required = false) String researchId, Model model) {
        RdVO vo = null;
        if (researchId != null && !researchId.isEmpty()) {
            vo = rddao.selectOne(researchId);
            model.addAttribute("vo", vo); // 수정 모드
        }

        // 연구ID (신규 생성 시만 사용)
        String newResearchId = null;
        if (vo == null) {
            String lastId = rddao.selectLastResearchId();
            int newIdNum = 11;
            if (lastId != null && lastId.startsWith("RD_")) {
                try {
                    int cur = Integer.parseInt(lastId.substring(3));
                    newIdNum = cur + 1;
                } catch(Exception ignore) {}
            }
            newResearchId = String.format("RD_%05d", newIdNum);
            model.addAttribute("newResearchId", newResearchId);
        }

        // 40번 기술부 담당자 리스트
        List<User_employeesVO> allUsers = userEmployeesdao.selectList();
        List<User_employeesVO> techUsers = new ArrayList<User_employeesVO>();
        for (User_employeesVO u : allUsers) {
            if (u.getDepartment_id() == 40) techUsers.add(u);
        }
        List<String> modelIdList = sqlSession.selectList("models.selectAllIds");

        model.addAttribute("list1", techUsers);
        model.addAttribute("modelIdList", modelIdList);

        return view + "rdform.jsp";
    }

    // 등록 처리
    @RequestMapping(value = "/insert.do", method = RequestMethod.POST)
    public String insert(@ModelAttribute RdVO vo) {
        rddao.insert(vo);
        return "redirect:/rd_list.do";
    }

    // 수정 처리
    @RequestMapping(value = "/update.do", method = RequestMethod.POST)
    public String update(@ModelAttribute RdVO vo) {
        rddao.update(vo);
        return "redirect:/rd_list.do";
    }

    // 삭제 처리
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    public String delete(@RequestParam("researchId") String researchId) {
        rddao.delete(researchId);
        return "redirect:/rd_list.do";
    }

    // R&D View용 API (ajax 등 활용 시)
    @RequestMapping("/api/vw_rd_research")
    @ResponseBody
    public List<Map<String, Object>> getRdResearchList() {
        return sqlSession.selectList("vw_rd.selectAll");
    }
}
