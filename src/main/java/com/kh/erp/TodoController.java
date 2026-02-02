package com.kh.erp;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.TodoDAO;
import vo.TodoVO;

@Controller
public class TodoController {

	private static final String VIEW_TODOPATH = "/WEB-INF/views/todo/";
	
	private TodoDAO todoDAO;
	
	public TodoController(TodoDAO todoDAO) {
		this.todoDAO = todoDAO;
	}
	
	@RequestMapping("/todo_list.do")
	public String list(Model model, HttpSession session) {
	    // 테스트용: 세션에 로그인 사용자 강제 주입
	    session.setAttribute("user_id", "user001");

	    List<TodoVO> list = todoDAO.selectList();
	    model.addAttribute("list", list);
	    return VIEW_TODOPATH + "todo_list.jsp";
	}

	

	//특정 연도/월 기준 일정 조회
	@RequestMapping("/todo.do")
	public String todoByMonth(String year, String month, String day, Model model) {

		List<TodoVO> list;

		// day가 null이거나 빈 문자열이 아니면 -> 해당 일의 일정만
		if (day != null && !day.isEmpty()) {
			list = todoDAO.selectByDate(year, month, day);
			model.addAttribute("title", year + "년 " + month + "월 " + day + "일 일정");
		} else {
			list = todoDAO.selectByMonth(year, month);
			model.addAttribute("title", year + "년 " + month + "월 일정");
		}

		// 공통 모델 값
		model.addAttribute("list", list);
		model.addAttribute("year", year);
		model.addAttribute("month", month);
		model.addAttribute("day", day);
		return VIEW_TODOPATH + "todo_list.jsp";
	}
	
	@RequestMapping(value="/todo_insert.do", produces = "text/plain;charset=UTF-8")
	@ResponseBody
	public String insertTodo(TodoVO vo, HttpSession session) {
	    String userId = (String) session.getAttribute("user_id");

	    System.out.println("id:" + userId);
	    System.out.println(vo.getTodo_year());
	    System.out.println(vo.getTodo_month());
	    System.out.println(vo.getTodo_day());
	    
	    if (userId == null || userId.isEmpty()) {
	        return "로그인 필요";
	    }

	    vo.setUser_id(userId);
	    vo.setStatus("미완료".trim());
	
	    todoDAO.insert(vo);
	    return "완료";
	}

	@RequestMapping(value="/todo_update.do", produces = "text/plain;charset=UTF-8")
	@ResponseBody
	public String updateTodo(TodoVO vo) {
		int result = todoDAO.update(vo);
		return result > 0 ? "완료" : "실패";
	}
	
	// 수정 폼으로 이동
	@RequestMapping("/todo_edit_form.do")
	public String editForm(String todo_id, Model model) {
	    TodoVO vo = todoDAO.selectOne(todo_id); // DAO에 selectOne()이 있어야 함
	    model.addAttribute("vo", vo);
	    return VIEW_TODOPATH + "todo_edit_form.jsp";
	}

	// 삭제 처리
	@RequestMapping("/todo_delete.do")
	public String delete(String todo_id, String year, String month) {
	    todoDAO.delete(todo_id);
	    return "redirect:todo.do?year=" + year + "&month=" + month;
	}

	
}
	

