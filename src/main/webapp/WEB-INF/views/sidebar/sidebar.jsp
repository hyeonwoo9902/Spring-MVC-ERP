<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${ empty sessionScope.loginUser }">
  <script>
    alert("로그인 후 이용해주세요");
    location.href="${pageContext.request.contextPath}/login.do";
  </script>
</c:if>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>ERP 사이드바</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/side_nav.css"/>

<script>
document.addEventListener("DOMContentLoaded", function () {
  const currentUrl = window.location.pathname;

  document.querySelectorAll(".menu-toggle").forEach(menuToggle => {
    const submenu = menuToggle.nextElementSibling;

    // 현재 URL에 해당하는 메뉴 자동 펼침 (단, .active는 제거)
    let isMatch = false;
    submenu.querySelectorAll("a").forEach(link => {
      if (currentUrl.includes(link.getAttribute("href")) || currentUrl.includes(menuToggle.dataset.href)) {
        submenu.style.display = "block";
        isMatch = true;
      }
    });

    menuToggle.addEventListener("click", function () {
      const isVisible = submenu.style.display === "block";

      // 펼칠 메뉴 외 모두 닫기
      document.querySelectorAll(".sidebar ul ul").forEach(ul => {
        if (ul !== submenu) ul.style.display = "none";
      });

      submenu.style.display = isVisible ? "none" : "block";

      const targetHref = this.dataset.href;
      if (targetHref && !isVisible) {
        setTimeout(() => {
          window.location.href = targetHref;
        }, 200);
      }

      menuToggle.scrollIntoView({ behavior: "smooth", block: "center" });
    });

    // 페이지 로딩 시 매칭되는 메뉴는 열어두되 스타일 강조 안 함
    if (isMatch) {
      submenu.style.display = "block";
    }
  });
});
</script>


</head>
<body>
<div class="main">
  <div class="sidebar">
    <div class="logo-container">
      <a href="/erp/erp_main.do">
        <img src="/erp/resources/image/humis.png" alt="Humis Company Logo" />
      </a>
    </div>

    <ul>
      <li>
        <div class="menu-toggle" data-href="/erp/user_main.do">인사부서</div>
        <ul>
          <li><a href="/erp/jogic.do">조직관리</a></li>
          <li><a href="/erp/vac_list.do">휴가신청</a></li>
          <li><a href="/erp/useremp_list.do">사내연락망</a></li>
          <li><a href="/erp/emc_list.do">비상연락망</a></li>
        </ul>
      </li>
      <li>
        <div class="menu-toggle" data-href="/erp/pro_main.do">생산부서</div>
        <ul>
          <li><a href="/erp/production_plan.do">생산계획</a></li>
          <li><a href="/erp/production_main.do">생산</a></li>
          <li><a href="/erp/material_status.do">자재관리</a></li>
          <li><a href="/erp/quality_list.do">품질관리</a></li>
          <li><a href="/erp/del_list.do">배송관리</a></li>
          <li><a href="/erp/model_acc_info.do">전체품목</a></li>
          
        </ul>
      </li>
      <li>
        <div class="menu-toggle" data-href="/erp/sell_main.do">구매부서</div>
        <ul>
          <li><a href="/erp/pr_list.do">PR 생성 / 등록</a></li>
          <li><a href="/erp/list_for_po.do">PO 등록</a></li>
          <li><a href="/erp/po_list.do">PO 목록</a></li>
          <li><a href="/erp/pr_cost.do">구매단가</a></li>
          <li><a href="/erp/register_new_item.do">제품등록</a></li>
          <li><a href="/erp/register_new_acc.do">악세사리등록</a></li>
          
        </ul>
      </li>
      <li>
        <div class="menu-toggle" data-href="/erp/tech_main.do">기술부서</div>
        <ul>
          <li><a href="/erp/rma_list.do">RMA관리</a></li>
          <li><a href="/erp/rd_list.do">R&D</a></li>
          <li><a href="/erp/qa_list.do">QA</a></li>
          <li><a href="/erp/vis_list.do">방문지원</a></li>
          <li><a href="/erp/estimatewriter/view.do">견적</a></li>
        </ul>
      </li>
      <li>
        <div class="menu-toggle" data-href="/erp/sale_main.do">영업부서</div>
        <ul>
          <li><a href="/erp/btob_list.do">거래처 관리</a></li>
          <li><a href="/erp/todo_list.do">영업 일정 관리</a></li>
          <li><a href="/erp/sales_list.do">매출실적 관리</a></li>
          <li><a href="/erp/material_status.do">자재 관리</a></li>
          <li><a href="/erp/saleorder_list.do">수주서</a></li>
        </ul>
      </li>
    </ul>
  </div>

  
</div>
</body>
</html>
