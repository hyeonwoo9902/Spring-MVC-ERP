package com.kh.erp;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import path.ViewPathCall;


@Controller
public class LikeofproductController {
	private String view = ViewPathCall.VIEW_LIKE_OF_PRODUCT;
	@RequestMapping("like_of_product.do")
	public String like_of_product(Model model) {
	    List<Map<String, String>> bestProductList = new ArrayList<>();

	    Map<String, String> item1 = new HashMap<>();
	    item1.put("name", "MEAN WELL DDR-480C-12 DC-DC 컨버터");
	    item1.put("img", "/erp/resources/likeofproductimg/MEAN WELL DDR-480.jpg.jpeg");
	    item1.put("price", "228,800");
	    item1.put("desc", "MEAN WELL의 대표적인 DC-DC 컨버터");
	    item1.put("badge", "BEST");
	    item1.put("spec", "입력전압: 24VDC, 출력전압: 12VDC, 전류: 40A, 효율: 94%");
	    item1.put("link", "https://www.mouser.kr/ProductDetail/MEAN-WELL/DDR-480C-12?qs=7MVldsJ5UawunUe2DZGlwQ%3D%3D&srsltid=AfmBOorooK7byOLsanSlKarwD6-ak5oSXlabnDw0MPsGuUng2so4f6Me");
	    bestProductList.add(item1);

	    Map<String, String> item2 = new HashMap<>();
	    item2.put("name", "EDS-4008 시리즈");
	    item2.put("img", "/erp/resources/likeofproductimg/moxa-eds-4008-series-image-(1).jpg");
	    item2.put("price", "");
	    item2.put("desc", "산업용 이더넷 스위치");
	    item2.put("badge", "BEST");
	    item2.put("spec", "포트수: 8, 입력전원: 24VDC, 동작온도: -40~75℃");
	    item2.put("link", "https://www.moxa.com/en/products/industrial-network-infrastructure/ethernet-switches/layer-2-managed-switches/eds-4008-series");
	    bestProductList.add(item2);

	    Map<String, String> item3 = new HashMap<>();
	    item3.put("name", "MOXA EDS-2005-ELP");
	    item3.put("img", "/erp/resources/likeofproductimg/moxa-eds-2005-elp-series-image-(1).jpg");
	    item3.put("price", "");
	    item3.put("desc", "5포트 미니형 스위치 (플라스틱하우징)");
	    item3.put("badge", "BEST");
	    item3.put("spec", "포트수: 5, 하우징: 플라스틱, 전원: 12~48VDC");
	    item3.put("link", "https://www.moxa.com/en/products/industrial-network-infrastructure/ethernet-switches/unmanaged-switches/eds-2005-elp-series");
	    bestProductList.add(item3);

	    Map<String, String> item4 = new HashMap<>();
	    item4.put("name", "Y190P(J1900)");
	    item4.put("img", "/erp/resources/likeofproductimg/Y190P(J1900).jpeg");
	    item4.put("price", "");
	    item4.put("desc", "팬리스 임베디드 컴퓨터(WIN Entry)");
	    item4.put("badge", "BEST");
	    item4.put("spec", "CPU: Intel J1900, 메모리: 4GB, 저장장치: 64GB SSD");
	    /*item4.put("link", "https://yoisys.co.kr/product/cherry-mx-keyboard/355/category/1/display/2/");*/
	    bestProductList.add(item4);

	    Map<String, String> item5 = new HashMap<>();
	    item5.put("name", "CHERRY MX 기계식 키보드(블랙)");
	    item5.put("img", "/erp/resources/likeofproductimg/QSENN-K7000 컴팩트 미니 키보드 (블랙) 키스킨 포함 (QSENN GP-K7000).jpg");
	    item5.put("price", "7,000");
	    item5.put("desc", "게이밍 기계식 키보드(체리 스위치)");
	    item5.put("badge", "BEST");
	    item5.put("spec", "스위치: Cherry MX, 색상: 블랙, 연결: USB");
	    /*item5.put("link", "https://yoisys.co.kr/product/cherry-mx-keyboard/355/category/1/display/2/");*/
	    bestProductList.add(item5);

	    Map<String, String> item6 = new HashMap<>();
	    item6.put("name", "EDS-208A");
	    item6.put("img", "/erp/resources/likeofproductimg/moxa-eds-208a-series-image-1-(1).jpg");
	    item6.put("price", "154,000");
	    item6.put("desc", "8포트 비관리형 이더넷 스위치");
	    item6.put("badge", "BEST");
	    item6.put("spec", "포트수: 8, 전원: 12~48VDC, 동작온도: -10~60℃");
	    item6.put("link", "https://www.moxa.com/en/products/industrial-network-infrastructure/ethernet-switches/unmanaged-switches/eds-208a-series");
	    bestProductList.add(item6);

	    Map<String, String> item7 = new HashMap<>();
	    item7.put("name", "Tosibox Lock 200");
	    item7.put("img", "/erp/resources/likeofproductimg/Tosibox Lock 200.jpeg");
	    item7.put("price", "200,000");
	    item7.put("desc", "원격 제어용 VPN 장비");
	    item7.put("badge", "BEST");
	    item7.put("spec", "인터페이스: 2xLAN, VPN 지원, 플러그앤플레이");
	    item7.put("link", "https://www.contra.at/mpattachment/file/download/id/179/");
	    bestProductList.add(item7);

	    Map<String, String> item8 = new HashMap<>();
	    item8.put("name", "MOXA EDS-205A");
	    item8.put("img", "/erp/resources/likeofproductimg/moxa-eds-205a-series-image-1-(1).jpg");
	    item8.put("price", "223,100");
	    item8.put("desc", "5포트 비관리형 스위치");
	    item8.put("badge", "BEST");
	    item8.put("spec", "포트수: 5, 전원: 12~48VDC, 동작온도: -10~60℃");
	    item8.put("link", "https://www.moxa.com/en/products/industrial-network-infrastructure/ethernet-switches/unmanaged-switches/eds-205a-series");
	    bestProductList.add(item8);

	    Map<String, String> item9 = new HashMap<>();
	    item9.put("name", "MOXA NPort 5110");
	    item9.put("img", "/erp/resources/likeofproductimg/moxa-nport-5110-image.jpg");
	    item9.put("price", "200,000");
	    item9.put("desc", "RS232/485/422 시리얼 디바이스 서버");
	    item9.put("badge", "BEST");
	    item9.put("spec", "포트: RS232, 전원: 12~48VDC");
	    item9.put("link", "https://www.moxa.com/en/products/industrial-edge-connectivity/serial-device-servers/general-device-servers/nport-5100-series/nport-5110");
	    bestProductList.add(item9);

	    Map<String, String> item10 = new HashMap<>();
	    item10.put("name", "Nport 5130(RS-422/485)");
	    item10.put("img", "/erp/resources/likeofproductimg/moxa-nport-5130-image.jpg");
	    item10.put("price", "208,000");
	    item10.put("desc", "RS-485 포트 용 가변 풀업 / 다운 저항\r\n"
	    		+ "데이터 전송속도(Baudrate) : 50 bps to 921.6 kbps ");
	    item10.put("badge", "BEST");
	    item10.put("spec", "1포트 RS-422/485 시리얼 디바이스 서버");
	    item10.put("link", "https://www.moxa.com/en/products/industrial-edge-connectivity/serial-device-servers/general-device-servers/nport-5100-series/nport-5130");
	    bestProductList.add(item10);

	    model.addAttribute("bestProductList", bestProductList);
	    return view + "like_of_product.jsp"; // jsp 경로에 맞춰서 사용
	}
}

