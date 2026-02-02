<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
  <title>구매요청 목록</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/pr/pr_list_for_po.css"/>
  <!-- 이모지 아이콘 -->
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">

  
</head>
<body>
  <div id="main">
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
    	
    	<!-- ✅ 제목바 추가 -->
	  <div class="page-titlebar">
	    <h2>PO등록</h2>
	    <div class="btn-group">
	      <span><i class="fi fi-rr-search"></i>검색</span>
	    </div>
	  </div>
    	
      <div class="table-wrapper">
        <table class="table">
          <thead>
            <tr>
              <th>요청번호</th>
              <th>요청일</th>
              <th>요청부서</th>
              <th>요청자 아이디</th>
              <th>대표품명</th>
              <th>대표품번</th>
              <th>총액</th>
              <th>합계</th>
              <th>거래처</th>
              <th>내외자 구분</th>
              <th>통화</th>
              <th>진행상태</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="pr" items="${prList}">
              <tr ondblclick="location.href='create_po_form.do?pr_idx=${pr.pr_idx}'">
                <td>${pr.pr_idx}</td>
                <td>${pr.request_date}</td>
                <td>${pr.department_name}</td>
                <td>${pr.user_id}</td>
                <td>${pr.model_name}</td>
                <td>${pr.model_id}</td>
                <td>${pr.total_price}</td>
                <td>${pr.total_amount}</td>
                <td>${pr.business_id}</td>
                <td>${pr.procurement}</td>
                <td>${pr.currency}</td>
                <td>${pr.pr_status}</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</body>
</html>
