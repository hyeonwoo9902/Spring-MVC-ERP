<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
  <script>
    alert("로그인 후 이용하세요");
    location.href = "${pageContext.request.contextPath}/login.do";
  </script>
</c:if>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>구매 발주 등록</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/pr/create_po_form.css" />
</head>
<body>
  <div id="main">
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
      <div class="page-titlebar">
        <h2>구매 발주 등록</h2>
        <button type="submit" form="poForm">등록</button>
      </div>

      <form id="poForm" action="insert_po.do" method="post">
        <input type="hidden" name="pr_idx" value="${prDetail.get(0).pr_idx }" />

        <div class="form-grid">
          <input type="date" name="po_date" required placeholder="발주일">
          <input type="text" name="user_id" placeholder="사용자 아이디">
          <input type="text" name="department_id" placeholder="부서 ID">
        </div>

        <table class="data-table">
          <thead>
            <tr>
              <th>번호</th>
              <th>품명</th>
              <th>품번</th>
              <th>단위</th>
              <th>내외자</th>
              <th>거래처</th>
              <th>납기일</th>
              <th>수량</th>
              <th>통화</th>
              <th>환율</th>
              <th>단가</th>
              <th>비고</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="prDetailVO" items="${prDetail}" varStatus="status">
              <!-- Hidden inputs per row -->
              <input type="hidden" name="detailList[${status.index}].pr_detail_idx" value="${prDetailVO.pr_detail_idx}" />
              <input type="hidden" name="detailList[${status.index}].model_id" value="${prDetailVO.model_id}" />
              <input type="hidden" name="detailList[${status.index}].model_name" value="${prDetailVO.model_name}" />
              <input type="hidden" name="detailList[${status.index}].business_id" value="${prDetailVO.business_id}" />
              <input type="hidden" name="detailList[${status.index}].unit" value="${prDetailVO.unit}" />
              <input type="hidden" name="detailList[${status.index}].amount" value="${prDetailVO.amount}" />
              <input type="hidden" name="detailList[${status.index}].exchange_rate" value="${prDetailVO.exchange_rate}" />
              <input type="hidden" name="detailList[${status.index}].cost" value="${prDetailVO.cost}" />
              <input type="hidden" name="detailList[${status.index}].remark" value="${prDetailVO.remark}" />

              <tr>
                <td>${prDetailVO.pr_detail_idx}</td>
                <td>${prDetailVO.model_name}</td>
                <td>${prDetailVO.model_id}</td>
                <td>${prDetailVO.unit}</td>
                <td>${prDetailVO.procurement}</td>
                <td>${prDetailVO.business_id}</td>
                <td>${prDetailVO.deli_date}</td>
                <td>${prDetailVO.amount}</td>
                <td>${prDetailVO.currency}</td>
                <td>${prDetailVO.exchange_rate}</td>
                <td>${prDetailVO.cost}</td>
                <td>${prDetailVO.remark}</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </form>
    </div>
  </div>
</body>
</html>
