<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${ empty sessionScope.loginUser }">
<script>
  alert("로그인 후 이용하세요");
  location.href="${pageContext.request.contextPath}/login.do";
</script>
</c:if>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>RMA 리스트</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
<link rel="stylesheet" href="/erp/resources/css/rma/rma_list.css">
<!-- 이모지 아이콘 -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">

</head>
<body>
<div class="main">
  <div class="sidebar">
    <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
  </div>

  <div class="content">
    <!-- 1️ 제목바 : 제목 + 검색버튼 + 등록버튼 -->
    <div class="page-titlebar">
      <h2>RMA 리스트</h2>
      <div class="btn-group">
        <!-- 검색 버튼 -->
        <form action="${pageContext.request.contextPath}/rma_list.do" method="get" style="display:inline;">
          <button type="submit"><i class="fi fi-rr-search"></i>검색</button>
        </form>
        <!-- RMA 등록 -->
        <a href="${pageContext.request.contextPath}/rma_form.do"><i class="fi fi-rs-add-document"></i>RMA 등록</a>
      </div>
    </div>

    <!-- 2️ 제목 아래 검색 input -->
    <div class="filter-box">
      <input type="text" name="keyword" form="searchForm" value="${keyword}" placeholder="고객명, 품목명 등 검색">
      <!-- form과 연결하려면 id 지정 -->
      <form id="searchForm" action="${pageContext.request.contextPath}/rma_list.do" method="get"></form>
    </div>

    <!-- 3️ 테이블 -->
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>RMAID</th>
            <th>담당자ID</th>
            <th>품목명</th>
            <th>고객명</th>
            <th>고객번호</th>
            <th>고객메일</th>
            <th>RMA상태</th>
            <th>원인</th>
            <th>진행상태</th>
            <th>접수일</th>
            <th>종료일</th>
            <th>첨부파일</th>
            <th>비고</th>
            <th>관리</th>
          </tr>
        </thead>
        <tbody>
          <c:if test="${not empty list}">
            <c:forEach var="vo" items="${list}">
              <tr>
                <td>
                  <a href="${pageContext.request.contextPath}/rma_form.do?rma_id=${vo.rma_id}" class="link-edit">
                    ${vo.rma_id}
                  </a>
                </td>
                <td>${vo.user_id}</td>
                <td>${vo.order_id}</td>
                <td>${vo.customer_name}</td>
                <td>${vo.customer_phone}</td>
                <td>${vo.customer_email}</td>
                <td>${vo.rma_type}</td>
                <td>${vo.issue}</td>
                <td>${vo.status}</td>
                <td><fmt:formatDate value="${vo.today}" pattern="yyyy-MM-dd"/></td>
                <td><fmt:formatDate value="${vo.approved_date}" pattern="yyyy-MM-dd"/></td>
                <td>
                  <c:if test="${not empty vo.image_path}">
                    <span class="file-name">
                      <c:out value="${vo.image_path.substring(vo.image_path.lastIndexOf('/') + 1)}"/>
                    </span>
                  </c:if>
                </td>
                <td>${vo.remark}</td>
                <td>
                  <a href="${pageContext.request.contextPath}/rma_form.do?rma_id=${vo.rma_id}" class="link-edit">수정</a>
                  <form action="${pageContext.request.contextPath}/rma_delete.do" method="post" style="display:inline;">
                    <input type="hidden" name="rma_id" value="${vo.rma_id}" />
                    <button type="submit" class="btn-del" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </c:if>
          <c:if test="${empty list}">
            <tr>
              <td colspan="14" class="no-result">검색 결과가 없습니다.</td>
            </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
