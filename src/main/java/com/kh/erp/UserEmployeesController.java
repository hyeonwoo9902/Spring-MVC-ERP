package com.kh.erp;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.Emc_listDAO;
import dao.JogicDAO;
import dao.UserEmployeesDAO;
import dao.VacationDAO;
import path.ViewPathCall;
import vo.JogicVO;
import vo.User_employeesVO;

@Controller

public class UserEmployeesController {

	private String view1 = ViewPathCall.VIEW_USEREMP;
	private String view2 = ViewPathCall.VIEW_SIDEBAR;
	private String view3 = ViewPathCall.VIEW_JOGIC;
	private String view4 = ViewPathCall.VIEW_LOGIN;

	private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
	private UserEmployeesDAO useremp_dao;
	private JogicDAO jogic_dao;
	private Emc_listDAO emc_listdao;
	

	public UserEmployeesController(UserEmployeesDAO useremp_dao, JogicDAO jogic_dao, Emc_listDAO emc_listdao) {
		this.useremp_dao = useremp_dao;
		this.jogic_dao = jogic_dao;
		this.emc_listdao = emc_listdao;
	}

	@RequestMapping("/login.do" )
	public String login() {
		return view4 + "login.jsp";
	}

	// ✅ 로그인 폼
	@RequestMapping(value = "/login2.do", method = RequestMethod.GET)
	public String loginForm() {
		return view4 + "login.jsp";
	}

	// ✅ 로그인 처리
	@RequestMapping(value = "/login3.do", method = RequestMethod.POST)
	public String login(@RequestParam("user_id") String user_id, @RequestParam("password") String password,
			HttpSession session, Model model) {
		User_employeesVO user = useremp_dao.findByUserId(user_id);

		if (user == null || !password.equals(user.getPassword())) {
			model.addAttribute("error", "아이디 또는 비밀번호가 틀렸습니다.");
			return view4 + "login.jsp";
		}

		session.setAttribute("loginUser", user);

		return "redirect:/erp_main.do";
	}

	@RequestMapping("/sidebar.do")
	public String sidebar() {
		return view2 + "sidebar.jsp";
	}

	@RequestMapping("/useremp_list.do")
	public String listUseremp(Model model) {
		List<User_employeesVO> list = useremp_dao.selectList();
		model.addAttribute("list", list);
		return view1 + "useremployees.jsp";
	}

	@RequestMapping("/jogic.do")
	public String jogic(Model model) {
		List<JogicVO> list = jogic_dao.selectList();
		model.addAttribute("list", list);
		return view3 + "jogic.jsp";
	}

	@RequestMapping("/jogic_form.do")
	public String jogicForm(String emp_num, Model model) {
		if (emp_num != null) {
			JogicVO vo = jogic_dao.selectOne(emp_num);
			model.addAttribute("vo", vo);
		}
		return view3 + "jogic_form.jsp";
	}

	@RequestMapping("/jogic_insert.do")
	public String jogicInsert(JogicVO vo) {
		jogic_dao.insert(vo);
		return "redirect:/jogic.do";
	}

	@RequestMapping("/jogic_update.do")
	public String jogicUpdate(JogicVO vo) {
		jogic_dao.update(vo);
		return "redirect:/jogic.do";
	}

	@RequestMapping("/jogic_delete.do")
	public String jogicDelete(String emp_num) {
		 
		useremp_dao.delete(emp_num);
		jogic_dao.delete(emp_num);
		emc_listdao.deleteByEmpNum(emp_num);
	
		return "redirect:/jogic.do";
	}
	
	@RequestMapping(value = "/getNextUserId.do", produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String getNextUserId() {
	    String nextId = useremp_dao.getNextUserId();
	    return nextId;
	}

	@RequestMapping(value = "/checkPhone.do", produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String checkPhone(@RequestParam("phone_number") String phone_number) {
	    boolean duplicate = useremp_dao.isDuplicatePhoneNumber(phone_number);
	    return duplicate ? "이미 사용 중입니다" : "사용 가능";
	}

	@RequestMapping(value = "/checkEmail.do", produces = "text/plain; charset=UTF-8")
	@ResponseBody
	public String checkEmail(@RequestParam("email") String email) {
	    boolean duplicate = useremp_dao.isDuplicateEmail(email);
	    return duplicate ? "이미 사용 중입니다" : "사용 가능";
	}




	@ResponseBody
	@RequestMapping(value="/getAutoValues.do", method=RequestMethod.GET)
	public String getAutoValues() {
	    // 예시 랜덤 값 생성
	    String emp = "25" + String.format("%03d", new Random().nextInt(10000));
	    String uid = "HU" + String.format("%03d", new Random().nextInt(1000));
	    return "emp_num:" + emp + ",user_id:" + uid;
	}
	
	//조직도 오름차순 내림차순 컨트롤러
		@RequestMapping("/jogic_search.do")
		public String jogicSearch(HttpServletRequest request, Model model) {
			
			String sortCol = request.getParameter("sortCol");
			String sortDir = request.getParameter("sortDir");
			
			Map<String, Object> map = new HashMap<String, Object>();
			
			if(sortCol != null && !sortCol.isEmpty()) map.put("sortCol", sortCol);
			if(sortDir != null && !sortDir.isEmpty()) map.put("sortDir", sortDir);
			
			List<JogicVO> list = jogic_dao.selectListSorted(map);
			model.addAttribute("list",list);
			
			return ViewPathCall.VIEW_JOGIC + "jogic_table.jsp";
		}
		
		//부서번호 정렬
		@RequestMapping("/user_search.do")
		public String userSearch(HttpServletRequest request, Model model) {
			
			String sortCol = request.getParameter("sortCol");
			String sortDir = request.getParameter("sortDir");
			
			
			Map<String, Object> map = new HashMap<String, Object>();

			if(sortCol != null && !sortCol.isEmpty()) map.put("sortCol", sortCol);
			if(sortDir != null && !sortDir.isEmpty()) map.put("sortDir", sortDir);
		
			
			List<User_employeesVO> list = useremp_dao.selectUserdepartment(map);
			model.addAttribute("list",list);
			
			return ViewPathCall.VIEW_USEREMP + "user_table.jsp";
		}
		
	
}
