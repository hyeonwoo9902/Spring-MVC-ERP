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
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>PR 생성 / 등록</title>
		<link rel="stylesheet" href="/erp/resources/css/reset.css" />
		<link rel="stylesheet" href="/erp/resources/css/pr/pr_list_page.css" />
		
		<!-- 이모지 css 추가 -->
		<link rel="stylesheet"
			href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
		<link rel="stylesheet"
			href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">
		
		<script src="/erp/resources/js/httpRequest.js"></script>
		<script>
			function createPR() {
				location.href = "create_pr_form.do";
			}
			function viewDetail(idx) {
				location.href = "view_pr_detail.do?pr_idx=" + idx;
			}
			function searchList(form) {
			    // form 요소에서 값 읽기
			    const startDate    = form.start_date.value.trim();
			    const endDate      = form.end_date.value.trim();
			    const deliDate     = form.deli_date.value.trim();
			    const userName     = form.user_name.value.trim();
			    const departmentId = form.department_id.value.trim();
			    const modelName    = form.model_name.value.trim();
			    const providerNum  = form.provider_num.value.trim();
			    const deliPlace    = form.deli_place.value.trim();
			    const price        = form.price.value.trim();
			    const coin         = form.coin.value.trim();
			    const note         = form.note.value.trim();

			    // 유효성 체크 (필요시)
			    // if (startDate && endDate && startDate > endDate) {
			    //     alert("날짜 범위를 확인하세요.");
			    //     return;
			    // }

			    // 파라미터 조립
			    let params = new URLSearchParams();
			    if (startDate)    params.append("start_date", startDate);
			    if (endDate)      params.append("end_date", endDate);
			    if (deliDate)     params.append("deli_date", deliDate);
			    if (userName)     params.append("user_name", userName);
			    if (departmentId) params.append("department_id", departmentId);
			    if (modelName)    params.append("model_name", modelName);
			    if (providerNum)  params.append("provider_num", providerNum);
			    if (deliPlace)    params.append("deli_place", deliPlace);
			    if (price)        params.append("price", price);
			    if (coin)         params.append("coin", coin);
			    if (note)         params.append("note", note);

			    // Ajax 호출
			    sendRequest("search_pr_list.do", params.toString(), searchResultFn, "post");
			}
			function searchResultFn() {
			    if (xhr.readyState === 4 && xhr.status === 200) {
			        document.getElementById("prListTbody").innerHTML = xhr.responseText;
			    }
			}
		</script>
</head>
<body>
  <div class="main">
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
      <div class="page-titlebar">
        <h2>구매요청서</h2>
        <div class="btn-group">
          <button type="button" onclick="searchList(document.getElementById('searchForm'))">
            <i class="fi fi-rr-search"></i> 조회
          </button>
          <button type="button" onclick="createPR()">
            <i class="fi fi-rs-add-document"></i> 등록
          </button>
        </div>
      </div>

      <form id="searchForm" class="filter-box">
        <div>
          <label>작성일</label>
          <input type="date" name="start_date">
        </div>
        <div>
          <label>~</label>
          <input type="date" name="end_date">
        </div>
        <div>
          <label>납기예정일</label>
          <input type="date" name="deli_date">
        </div>
        <div>
          <label>담당자</label>
          <input type="text" name="user_name">
        </div>
        <div>
          <label>부서</label>
          <select name="department_id">
            <option>::부서::</option>
            <option>생산부</option>
          </select>
        </div>
        <div>
          <label>품목명</label>
          <input type="text" name="model_name">
        </div>
        <div>
          <label>거래처번호</label>
          <input type="number" name="provider_num">
        </div>
        <div>
          <label>납품처</label>
          <input type="text" name="deli_place">
        </div>
        <div>
          <label>단가</label>
          <input type="text" name="price">
        </div>
        <div>
          <label>통화</label>
          <input type="text" name="coin">
        </div>
        <div>
          <label>비고</label>
          <input type="text" name="note">
        </div>
      </form>

      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>품의번호</th>
              <th>품의날짜</th>
              <th>요청부서</th>
              <th>요청자</th>
              <th>대표품명</th>
              <th>대표품번</th>
              <th>품의수량</th>
              <th>품의총액</th>
              <th>거래처</th>
              <th>내외자분류</th>
              <th>통화</th>
              <th>상태</th>
            </tr>
          </thead>
          <tbody id="prListTbody">
            <c:forEach var="prViewVO" items="${prList }">
              <tr ondblclick="viewDetail('${prViewVO.pr_idx}')">
                <td>${prViewVO.pr_idx }</td>
                <td>${prViewVO.request_date }</td>
                <td>${prViewVO.department_name }</td>
                <td>${prViewVO.user_id }</td>
                <td>${prViewVO.model_name }</td>
                <td>${prViewVO.model_id }</td>
                <td>${prViewVO.total_amount }</td>
                <td>${prViewVO.total_price }</td>
                <td>${prViewVO.business_id }</td>
                <td>${prViewVO.procurement }</td>
                <td>${prViewVO.currency }</td>
                <td>${prViewVO.pr_status }</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</body>
</html>
