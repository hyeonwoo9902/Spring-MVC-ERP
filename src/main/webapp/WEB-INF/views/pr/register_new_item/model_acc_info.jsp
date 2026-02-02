<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>모델 및 악세사리 리스트</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css">
  <style>
    .page-titlebar{display:flex;justify-content:space-between;align-items:center;background:#4a5568;color:#fff;padding:12px 20px;border-radius:4px 4px 0 0;}
    .page-titlebar .btn-group{display:flex;align-items:center;gap:12px;}
    button {
	background: none;
	border: none;
	padding: 0;
	margin: 0 6px;
	font-size: 16px;
	cursor: pointer;
	color: inherit;
}
    .tab-btns{display:flex;gap:10px;margin-bottom:20px;}
    .tab-btns button{padding:10px 20px;border:1px solid #ccc;background:#f0f0f0;cursor:pointer;}
    .tab-btns .active{background:#007bff;color:#fff;font-weight:bold;}
    .tab-content{display:none;}
    .tab-content.active{display:block;}
    table{width:100%;border-collapse:collapse;}
    th,td{border:1px solid #ddd;padding:8px;font-size:14px;text-align:center;}
    th{background:#f1f1f1;}
    .paging{margin:12px 0;text-align:center;}
    .paging a{display:inline-block;margin:0 3px;padding:4px 8px;border:1px solid #ccc;background:#f9f9f9;text-decoration:none;color:#333;}
    .paging a.active-page{background:#007bff;color:#fff;font-weight:bold;border-color:#007bff;}
    .paging a.disabled{pointer-events:none;opacity:.4;}
  </style>
  <script>
    function switchTab(tab) {
      document.querySelectorAll('.tab-btns button').forEach(btn => btn.classList.remove('active'));
      document.querySelectorAll('.tab-content').forEach(el => el.classList.remove('active'));
      document.getElementById(tab + '-btn').classList.add('active');
      document.getElementById(tab + '-content').classList.add('active');
      // 주소표시줄에 탭 상태 반영
      const url = new URL(window.location.href);
      url.searchParams.set('tab', tab);
      history.replaceState(null, '', url.toString());
    }
    window.onload = function () {
      var tab = new URLSearchParams(location.search).get('tab') || 'model';
      switchTab(tab);
    }
  </script>
</head>
<body>
<div class="main">
  <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
  <div class="content">

    <div class="page-titlebar">
      <h2>모델 및 악세사리 리스트</h2>
      <div class="btn-group tab-btns">
        <button id="model-btn" onclick="switchTab('model')">모델</button>
        <button id="accessory-btn" onclick="switchTab('accessory')">악세사리</button>
      </div>
    </div>

    <%-- 공통 페이징 설정 --%>
    <c:set var="pageSize" value="20"/>
    <c:set var="blockSize" value="10"/>

    <%-- ======================= 모델 탭 ======================= --%>
    <div id="model-content" class="tab-content">
      <c:set var="totalM" value="${fn:length(model_list)}"/>
      <c:set var="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
      <c:set var="totalPagesM" value="${(totalM + pageSize - 1) / pageSize}"/>
      <c:if test="${pageM < 1}"><c:set var="pageM" value="1"/></c:if>
      <c:if test="${pageM > totalPagesM}"><c:set var="pageM" value="${totalPagesM}"/></c:if>

      <c:set var="beginM" value="${(pageM - 1) * pageSize}"/>
      <c:set var="endM" value="${beginM + pageSize - 1}"/>
      <c:if test="${endM >= totalM}"><c:set var="endM" value="${totalM - 1}"/></c:if>

      <%-- 블록 계산 --%>
      <c:set var="blockIdxM" value="${(pageM - 1) / blockSize}"/>
      <c:set var="startPageM" value="${blockIdxM * blockSize + 1}"/>
      <c:set var="endPageM" value="${startPageM + blockSize - 1}"/>
      <c:if test="${endPageM > totalPagesM}"><c:set var="endPageM" value="${totalPagesM}"/></c:if>

      <table>
        <thead><tr><th>모델ID</th><th>모델명</th><th>시리즈ID</th></tr></thead>
        <tbody>
          <c:forEach var="m" items="${model_list}" begin="${beginM}" end="${endM}">
            <tr>
              <td>${m.model_id}</td>
              <td>${m.model_name}</td>
              <td>${m.series_id}</td>
            </tr>
          </c:forEach>
          <c:if test="${totalM == 0}">
            <tr><td colspan="3">데이터가 없습니다.</td></tr>
          </c:if>
        </tbody>
      </table>

      <div class="paging">
        <%-- « : 10장 뒤로 --%>
        <c:url var="mFirstBlockUrl" value="">
          <c:param name="tab" value="model"/>
          <c:param name="pageM" value="${pageM - blockSize < 1 ? 1 : pageM - blockSize}"/>
          <c:param name="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
        </c:url>
        <a href="${mFirstBlockUrl}" class="${pageM <= blockSize ? 'disabled' : ''}">&laquo;</a>

        <%-- ‹ : 1장 뒤로 --%>
        <c:url var="mPrevUrl" value="">
          <c:param name="tab" value="model"/>
          <c:param name="pageM" value="${pageM - 1 < 1 ? 1 : pageM - 1}"/>
          <c:param name="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
        </c:url>
        <a href="${mPrevUrl}" class="${pageM == 1 ? 'disabled' : ''}">&lsaquo;</a>

        <%-- 페이지 번호 --%>
        <c:forEach var="p" begin="${startPageM}" end="${endPageM}">
          <c:url var="mPageUrl" value="">
            <c:param name="tab" value="model"/>
            <c:param name="pageM" value="${p}"/>
            <c:param name="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
          </c:url>
          <a href="${mPageUrl}" class="${p == pageM ? 'active-page' : ''}">${p}</a>
        </c:forEach>

        <%-- › : 1장 앞으로 --%>
        <c:url var="mNextUrl" value="">
          <c:param name="tab" value="model"/>
          <c:param name="pageM" value="${pageM + 1 > totalPagesM ? totalPagesM : pageM + 1}"/>
          <c:param name="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
        </c:url>
        <a href="${mNextUrl}" class="${pageM == totalPagesM || totalPagesM == 0 ? 'disabled' : ''}">&rsaquo;</a>

        <%-- » : 10장 앞으로 --%>
        <c:url var="mLastBlockUrl" value="">
          <c:param name="tab" value="model"/>
          <c:param name="pageM" value="${pageM + blockSize > totalPagesM ? totalPagesM : pageM + blockSize}"/>
          <c:param name="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
        </c:url>
        <a href="${mLastBlockUrl}" class="${endPageM == totalPagesM ? 'disabled' : ''}">&raquo;</a>
      </div>
    </div>

    <%-- =================== 악세사리 탭 =================== --%>
    <div id="accessory-content" class="tab-content">
      <c:set var="totalA" value="${fn:length(acc_list)}"/>
      <c:set var="pageA" value="${empty param.pageA ? 1 : param.pageA}"/>
      <c:set var="totalPagesA" value="${(totalA + pageSize - 1) / pageSize}"/>
      <c:if test="${pageA < 1}"><c:set var="pageA" value="1"/></c:if>
      <c:if test="${pageA > totalPagesA}"><c:set var="pageA" value="${totalPagesA}"/></c:if>

      <c:set var="beginA" value="${(pageA - 1) * pageSize}"/>
      <c:set var="endA" value="${beginA + pageSize - 1}"/>
      <c:if test="${endA >= totalA}"><c:set var="endA" value="${totalA - 1}"/></c:if>

      <c:set var="blockIdxA" value="${(pageA - 1) / blockSize}"/>
      <c:set var="startPageA" value="${blockIdxA * blockSize + 1}"/>
      <c:set var="endPageA" value="${startPageA + blockSize - 1}"/>
      <c:if test="${endPageA > totalPagesA}"><c:set var="endPageA" value="${totalPagesA}"/></c:if>

      <table>
        <thead><tr><th>악세사리ID</th><th>악세사리명</th><th>설명</th><th>모델ID</th></tr></thead>
        <tbody>
          <c:forEach var="a" items="${acc_list}" begin="${beginA}" end="${endA}">
            <tr>
              <td>${a.accessories}</td>
              <td>${a.accessories_name}</td>
              <td>${a.accessories_info}</td>
              <td>${a.model_id}</td>
            </tr>
          </c:forEach>
          <c:if test="${totalA == 0}">
            <tr><td colspan="4">데이터가 없습니다.</td></tr>
          </c:if>
        </tbody>
      </table>

      <div class="paging">
        <c:url var="aFirstBlockUrl" value="">
          <c:param name="tab" value="accessory"/>
          <c:param name="pageA" value="${pageA - blockSize < 1 ? 1 : pageA - blockSize}"/>
          <c:param name="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
        </c:url>
        <a href="${aFirstBlockUrl}" class="${pageA <= blockSize ? 'disabled' : ''}">&laquo;</a>

        <c:url var="aPrevUrl" value="">
          <c:param name="tab" value="accessory"/>
          <c:param name="pageA" value="${pageA - 1 < 1 ? 1 : pageA - 1}"/>
          <c:param name="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
        </c:url>
        <a href="${aPrevUrl}" class="${pageA == 1 ? 'disabled' : ''}">&lsaquo;</a>

        <c:forEach var="p" begin="${startPageA}" end="${endPageA}">
          <c:url var="aPageUrl" value="">
            <c:param name="tab" value="accessory"/>
            <c:param name="pageA" value="${p}"/>
            <c:param name="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
          </c:url>
          <a href="${aPageUrl}" class="${p == pageA ? 'active-page' : ''}">${p}</a>
        </c:forEach>

        <c:url var="aNextUrl" value="">
          <c:param name="tab" value="accessory"/>
          <c:param name="pageA" value="${pageA + 1 > totalPagesA ? totalPagesA : pageA + 1}"/>
          <c:param name="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
        </c:url>
        <a href="${aNextUrl}" class="${pageA == totalPagesA || totalPagesA == 0 ? 'disabled' : ''}">&rsaquo;</a>

        <c:url var="aLastBlockUrl" value="">
          <c:param name="tab" value="accessory"/>
          <c:param name="pageA" value="${pageA + blockSize > totalPagesA ? totalPagesA : pageA + blockSize}"/>
          <c:param name="pageM" value="${empty param.pageM ? 1 : param.pageM}"/>
        </c:url>
        <a href="${aLastBlockUrl}" class="${endPageA == totalPagesA ? 'disabled' : ''}">&raquo;</a>
      </div>
    </div>

  </div>
</div>
</body>
</html>
