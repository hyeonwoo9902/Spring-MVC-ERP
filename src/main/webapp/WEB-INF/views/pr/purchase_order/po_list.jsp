<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
  <title>구매발주서</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/pr/po_list.css" />
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-bold-straight/css/uicons-bold-straight.css">
  <script src="/erp/resources/js/httpRequest.js"></script>

  <script>
    function selectAll(t) {
        let checkboxes = document.querySelectorAll("input[name='po_idx']");
        let chk = document.getElementById("checkAll");
        for (let checkbox of checkboxes) {
            checkbox.checked = chk.checked;
        }
    }

    function submitCheck() {
        let checkedbox = document.querySelectorAll("input[name='po_idx']:checked");
        if (checkedbox.length === 0) {
            alert("항목을 선택하세요");
            return;
        }
        if (confirm("선택한 품의를 완료 처리 하시겠습니까?")) {
            document.getElementById("po_list").submit();
        }
    }
  </script>
</head>

<body>
<div id="main">
  <div class="sidebar">
    <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
  </div>

  <div class="content">

    <!-- 타이틀바 -->
    <div class="page-titlebar">
      <h2>구매발주서</h2>
      <div class="btn-group">
        <button type="button" class="btn-search">
          <i class="fi fi-rr-search"></i>조회
        </button>
        <button type="button" class="btn-process" onclick="submitCheck()">
          <i class="fi fi-bs-database"></i>처리
        </button>
      </div>
    </div>

    <!-- 검색 조건 영역 -->
    <div class="search-box">
      <form action="po_search.do" method="get" class="search-form">
        <label>품의일</label>
        <input type="date" name="startDate"> ~
        <input type="date" name="endDate">

        <label>품의번호</label>
        <input type="text" name="prNumber">

        <label>진행상태</label>
        <select name="status">
          <option value="">전체</option>
          <option value="대기중">대기중</option>
          <option value="완료">완료</option>
        </select>

        <label>품의부서</label>
        <input type="text" name="department">

        <label>품의담당자</label>
        <input type="text" name="user">

        <label>대표구매거래처</label>
        <input type="text" name="vendor">
      </form>
    </div>

    <!-- 테이블 -->
    <form id="po_list" action="po_approve.do" method="post">
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th><input type="checkbox" id="checkAll" onclick="selectAll(this)"></th>
              <th>품의번호</th>
              <th>요청번호</th>
              <th>품의일</th>
              <th>품의부서</th>
              <th>품의담당자</th>
              <th>대표품명</th>
              <th>대표품번</th>
              <th>품의수량</th>
              <th>품의금액</th>
              <th>진행상태</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="poList" items="${poList}">
              <tr>
                <td>
                  <c:if test="${poList.po_status ne '완료'}">
                    <input type="checkbox" name="po_idx" value="${poList.po_idx}" />
                  </c:if>
                </td>
                <td>${poList.po_idx}</td>
                <td>${poList.pr_idx}</td>
                <td>${poList.po_date}</td>
                <td>${poList.department_name}</td>
                <td>${poList.user_name}</td>
                <td>${poList.model_name}</td>
                <td>${poList.model_id}</td>
                <td>${poList.total_amount}</td>
                <td>${poList.total_price}</td>
                <td>${poList.po_status}</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </form>
  </div>
</div>
</body>
</html>
