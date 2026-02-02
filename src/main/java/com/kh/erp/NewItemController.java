package com.kh.erp;


import java.util.List;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import dao.ModelAndAccDAO;
import path.ViewPathCall;
import vo.AccVO;
import vo.CategoriesVO;
import vo.ModelVO;
import vo.SeriesVO;
import wrapper.AccItemListForm;
import wrapper.ModelItemListForm;

@Controller
public class NewItemController {
	private String view = ViewPathCall.VIEW_PATH_NEW_ITEM;
	private ModelAndAccDAO maa_dao;

	public NewItemController(ModelAndAccDAO maa_dao) {
		this.maa_dao = maa_dao;
	}

	@RequestMapping("/register_new_item.do")
	public String registerNewItem(Model model) {
		List<CategoriesVO> category_list = maa_dao.selectCategory();
		model.addAttribute("categories", category_list);
		return view + "register_new_item_form.jsp";
	}

	@RequestMapping("/get_series.do")
	@ResponseBody
	public String getSeries(String category_id) {
		List<SeriesVO> series_list = maa_dao.selectSeries(category_id);
		StringBuilder json = new StringBuilder();
		json.append("[");
		for (int i = 0; i < series_list.size(); i++) {
			SeriesVO s = series_list.get(i);

			String item = String.format(
					"{\"series_id\":\"%s\",\"series_name\":\"%s\"}",
					s.getSeries_id().replace("\"", "\\\""),
					s.getSeries_name().replace("\"", "\\\"")
					);

			json.append(item);

			if (i < series_list.size() - 1) {
				json.append(",");
			}
		}

		json.append("]");
		return json.toString();
	}

	@RequestMapping("/insert_item.do")
	public String insertItem(@ModelAttribute ModelItemListForm form, RedirectAttributes redirectAttr) {
		List<ModelVO> list = form.getInsertList();
		int successCount = 0;

		for (ModelVO vo : list) {
			if (vo.getSeries_id() != null && vo.getModel_name() != null) {
				int result = maa_dao.insertItem(vo);
				if (result > 0) {
					successCount++;
				}
			}
		}

		if (successCount > 0) {
			redirectAttr.addFlashAttribute("msg", "성공적으로 " + successCount + "건 등록되었습니다.");
		} else {
			redirectAttr.addFlashAttribute("msg", "등록에 실패했습니다.");
		}

		return "redirect:/register_new_item.do"; // 등록 폼 또는 목록 페이지로 이동
	}

	@RequestMapping("/register_new_acc.do")
	public String registerNewAcc() {
		return view + "register_new_acc.jsp";
	}

	@RequestMapping("/insert_accessory.do")
	public String insertAcc(@ModelAttribute AccItemListForm accessoryListForm, Model model, RedirectAttributes redirect) {
		List<AccVO> accList = accessoryListForm.getAccessoryList();
		int successCount = 0;
	    for (AccVO vo : accList) {
	        if (vo.getModel_id() != null && vo.getAccessories_name() != null && !vo.getAccessories_name().trim().isEmpty()) {
	            int result = maa_dao.insertAccessory(vo);  // Service → DAO → insert
	            if (result > 0) successCount++;
	        }
	    }

	    if (successCount > 0) {
	        redirect.addFlashAttribute("msg", successCount + "건 등록 성공하였습니다.");
	    } else {
	        redirect.addFlashAttribute("msg", "등록된 항목이 없습니다. 필수 항목을 확인해주세요.");
	    }

	    return "redirect:/accessory_register.do";
	}
	
	@RequestMapping("/search_model_for_acc.do")
	@ResponseBody
	public String searchModel(String keyword , Integer page, Integer size) {
	    if (page == null) page = 1;
	    if (size == null) size = 10;

	    int offset = (page - 1) * size;

	    List<ModelVO> modelList = maa_dao.searchModelByKeyword(keyword, offset, size);
	    int total = maa_dao.countModelByKeyword(keyword);

	    StringBuilder json = new StringBuilder();
	    json.append("{");
	    json.append("\"models\":[");

	    for (int i = 0; i < modelList.size(); i++) {
	        ModelVO m = modelList.get(i);
	        json.append(String.format(
	            "{\"model_id\":\"%s\",\"model_name\":\"%s\"}",
	            m.getModel_id().replace("\"", "\\\""),
	            m.getModel_name().replace("\"", "\\\"")
	        ));
	        if (i < modelList.size() - 1) json.append(",");
	    }

	    json.append("],");
	    json.append("\"total\":" + total + ",");
	    json.append("\"page\":" + page + ",");
	    json.append("\"size\":" + size);
	    json.append("}");

	    return json.toString();
	}

	

	
	@RequestMapping("/model_acc_info.do")
	public String modelAccInfo(Model model) {
		List<ModelVO> model_list = maa_dao.selectModelAll();
		List<AccVO> acc_list = maa_dao.selectAccAll();
		
		model.addAttribute("model_list", model_list);
		model.addAttribute("acc_list", acc_list);
		
		return view + "model_acc_info.jsp";
	}
}
