package com.kh.erp;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import path.ViewPathCall;

@Controller
public class FaqController {
    private String view = ViewPathCall.VIEW_FAQ;
    private static final int PAGE_SIZE = 8; // 페이지당 8개

    @RequestMapping("/faq.do")
    public String faqList(
        @RequestParam(value = "page", defaultValue = "1") int page,
        Model model) {
        List<Map<String, String>> faqList = makeAllFaqList();

        int total = faqList.size();
        int totalPages = (int)Math.ceil(total / (double)PAGE_SIZE);

        int start = (page - 1) * PAGE_SIZE;
        int end = Math.min(start + PAGE_SIZE, total);

        List<Map<String, String>> pageList = faqList.subList(start, end);

        model.addAttribute("faqList", pageList);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("startIndex", start); // 모달 id 인덱싱용

        return view + "faq_list.jsp";
    }

    private List<Map<String, String>> makeAllFaqList() {
        List<Map<String, String>> faqList = new ArrayList<>();
        faqList.add(makeFaq("1", "로그인", "비밀번호를 잊어버렸어요.", "관리자", "2024-07-29", "132", "비밀번호 찾기에서 이메일 인증 후 초기화 가능합니다."));
        faqList.add(makeFaq("2", "주문", "세금계산서 발급 가능한가요?", "운영팀", "2024-07-27", "98", "사업자 등록증을 보내주시면 발급해드립니다."));
        faqList.add(makeFaq("3", "배송", "배송비는 얼마인가요?", "운영팀", "2024-07-25", "75", "배송비는 3만원 이상 무료, 이하는 3,000원입니다."));
        faqList.add(makeFaq("4", "환불", "환불 절차가 궁금해요.", "CS", "2024-07-20", "54", "고객센터 문의 시 안내해 드립니다."));
        faqList.add(makeFaq("5", "회원정보", "회원탈퇴는 어떻게 하나요?", "관리자", "2024-07-15", "60", "마이페이지 > 회원탈퇴 메뉴에서 직접 탈퇴 가능합니다."));
        faqList.add(makeFaq("6", "상품", "재고 부족시 주문 불가한가요?", "운영팀", "2024-07-14", "43", "재고 부족시 입고 알림 신청 가능합니다 문의부탁드립니다."));
        faqList.add(makeFaq("7", "기타", "출장 지원 가능한가요?", "영업팀", "2024-07-13", "12", "출장 지원은 별도 견적 및 일정 협의가 필요합니다."));
        faqList.add(makeFaq("8", "AS", "제품 보증 기간은?", "기술팀", "2024-07-12", "9", "기본 1년, 일부 품목은 2년입니다 문의부탁드립니다."));
        faqList.add(makeFaq("9", "상품", "기술 문의는 어떻게 하나요?", "기술팀", "2024-07-10", "19", "상단 기술지원(방문지원) 메뉴를 이용해주세요."));
        faqList.add(makeFaq("10", "결제", "법인카드 결제 가능한가요?", "운영팀", "2024-07-09", "21", "법인카드, 현금, 무통장 입금 모두 가능합니다."));
        faqList.add(makeFaq("11", "로그인", "ID 중복 가입 방지 안내", "관리자", "2024-07-05", "30", "동일 이메일로 중복 가입할 수 없습니다."));
        faqList.add(makeFaq("12", "주문", "주문 내역 조회는 어디서?", "운영팀", "2024-07-04", "24", "마이페이지에서 전체 주문 내역 확인 가능합니다."));
        faqList.add(makeFaq("13", "배송", "묶음배송 지원하나요?", "운영팀", "2024-07-03", "22", "같은 주문건은 자동 묶음배송됩니다."));
        faqList.add(makeFaq("14", "환불", "취소시 환불 처리 기간", "CS", "2024-07-02", "20", "영업일 기준 2~3일 이내 환불됩니다."));
        faqList.add(makeFaq("15", "회원정보", "연락처 변경은?", "관리자", "2024-07-01", "18", "마이페이지 > 회원정보 수정에서 가능합니다 문의부탁드립니다."));
        faqList.add(makeFaq("16", "상품", "품절 상품 재입고 알림", "운영팀", "2024-06-30", "16", "재입고 알림 신청시 SMS 안내됩니다."));
        faqList.add(makeFaq("17", "기타", "오프라인 매장 운영 여부", "영업팀", "2024-06-29", "15", "현재 온라인 전용으로 운영중입니다."));
        faqList.add(makeFaq("18", "AS", "출장 AS 신청 방법", "기술팀", "2024-06-28", "12", "견적/문의 메뉴로 신청 바랍니다."));
        faqList.add(makeFaq("19", "상품", "구매 영수증 출력은?", "운영팀", "2024-06-27", "11", "주문내역 상세에서 직접 출력 가능합니다 문의부탁드립니다."));
        faqList.add(makeFaq("20", "결제", "분할 결제 가능한가요?", "운영팀", "2024-06-25", "9", "일부 카드사만 분할 결제 지원합니다."));
        return faqList;
    }

    private Map<String, String> makeFaq(String id, String category, String title, String author, String date, String views, String content) {
        Map<String, String> faq = new HashMap<>();
        faq.put("id", id);
        faq.put("category", category);
        faq.put("title", title);
        faq.put("author", author);
        faq.put("date", date);
        faq.put("views", views);
        faq.put("content", content);
        return faq;
    }
}
