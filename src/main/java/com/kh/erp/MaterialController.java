package com.kh.erp;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import dao.MaterialDAO;
import vo.AccInvenForMaterialVO;
import vo.MaterialInventoryVO;
import vo.MaterialStatusVO;

@Controller
public class MaterialController {
	MaterialDAO material_dao;
	private String view = path.ViewPathCall.VIEW_MATERIAL;
	public MaterialController(MaterialDAO material_dao) {
		this.material_dao = material_dao;
	}

	@RequestMapping("/material_status.do")
	public String materialStatus(Model model) {
		List<MaterialStatusVO> material_list = material_dao.selectMaterialAll();
		model.addAttribute("material_list", material_list);
		return view + "material_main.jsp";
	}

	@RequestMapping("/search_material.do")
	public String searchMaterial(String search_text, Model model) {
		System.out.println(search_text);
		List<MaterialStatusVO> material_list = material_dao.searchMaterial(search_text);
		model.addAttribute("material_list", material_list);
		return view + "material_search_result.jsp";
	}

	// ✅ 조회 (리스트)
	@RequestMapping("/accessories_inventory.do")
	public String list(Model model) {
		List<AccInvenForMaterialVO> list = material_dao.findAllAccessoryInventory();
		model.addAttribute("acc_inventory_list", list);
		return view + "accessories_inventory.jsp";
	}

	// ✅ 삽입
	@RequestMapping("/insert_accessory_inventory.do")
	public String insert(AccInvenForMaterialVO vo, RedirectAttributes ra) {
		// 🔍 모델 ID 검증
		if (!material_dao.existsByModelId(vo.getModel_id())) {
			ra.addFlashAttribute("msg", "❌ 존재하지 않는 모델 ID입니다.");
			return "redirect:/accessories_inventory.do";
		}

		// 🔍 악세사리 ID 검증
		if (!material_dao.existsByAccessoryId(vo.getAccessories_id())) {
			ra.addFlashAttribute("msg", "❌ 존재하지 않는 악세사리 ID입니다.");
			return "redirect:/accessories_inventory.do";
		}

		// ✅ 등록
		material_dao.saveAccessoryInventory(vo);
		ra.addFlashAttribute("msg", "✅ 악세사리 인벤토리 등록 완료");
		return "redirect:/accessories_inventory.do";
	}

	// ✅ 수정
	@RequestMapping("/update_accessory_inventory.do")
	public String update(AccInvenForMaterialVO vo) {
		material_dao.updateAccessoryInventoryById(vo);
		return "redirect:/accessories_inventory.do";
	}

	// ✅ 삭제
	@RequestMapping("/delete_accessory_inventory.do")
	public String delete(@RequestParam String model_id,
			@RequestParam String accessories_id) {
		Map<String, String> key = new HashMap<>();
		key.put("model_id", model_id);
		key.put("accessories_id", accessories_id);
		material_dao.deleteAccessoryInventoryByKey(key);
		return "redirect:/accessories_inventory.do";
	}

	@RequestMapping("/model_inventory.do")
	public String modelInventoryList(Model model) {
		List<MaterialInventoryVO> list = material_dao.findAllModelInventory();
		model.addAttribute("model_inventory_list", list);
		return view + "model_inventory.jsp";
	}

	@RequestMapping("/insert_model_inventory.do")
	public String insertModelInventory(MaterialInventoryVO vo, RedirectAttributes ra) {
		if (!material_dao.existsByModelId(vo.getModel_id())) {
			ra.addFlashAttribute("msg", "❌ 존재하지 않는 모델 ID입니다.");
			return "redirect:/model_inventory.do";
		}

		material_dao.saveModelInventory(vo);
		ra.addFlashAttribute("msg", "✅ 모델 자재현황 등록 완료");
		return "redirect:/model_inventory.do";
	}

	@RequestMapping("/update_model_inventory.do")
	public String updateModelInventory(MaterialInventoryVO vo) {
		material_dao.updateModelInventoryById(vo);
		return "redirect:/model_inventory.do";
	}

	@RequestMapping("/delete_model_inventory.do")
	public String deleteModelInventory(@RequestParam String model_id, @RequestParam String month_inv_idx) {
		Map<String, String> key = new HashMap<>();
		key.put("model_id", model_id);
		key.put("month_inv_idx", month_inv_idx);
		material_dao.deleteModelInventoryByKey(key);
		return "redirect:/model_inventory.do";
	}
}
