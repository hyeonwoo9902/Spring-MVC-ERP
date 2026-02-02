<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>   
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
<title>매출 실적 관리</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/sale/sale_list.css" />
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<script src="/erp/resources/js/httpRequest.js"></script>


<script>
window.onload = function(){
  let url = "sales_search.do";
  let param = "";
  sendRequest(url,param,searchResultFn,"post");
}

function search(f){
  let url = "sales_search.do";
  let param = "user_id="+f.user_id.value + 
              "&user_name=" + f.user_name.value + 
              "&business_name=" + f.business_name.value +
              "&start_date=" + f.start_date.value + 
              "&end_date=" + f.end_date.value +
              "&SalesColumn=" + SalesColumn +
              "&SalesOrder=" + SalesOrder;
  sendRequest(url,param,searchResultFn,"post");
}

function searchResultFn(){
  if(xhr.readyState ==4 && xhr.status == 200){
    let data = xhr.responseText.trim();
    document.getElementById("sale_list").innerHTML = data;	
  }
}

let SalesColumn = '';
let SalesOrder='asc';
function salesby(column){
  if(SalesColumn == column){
    SalesOrder = SalesOrder == 'asc'? 'desc':'asc';
  }else{
    SalesColumn = column;
    SalesOrder = 'asc';
  }
  search(document.getElementById("searchForm"));
}
</script>
</head>

<body>
<div class="main">
  <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>

  <div class="content">
    <!-- 제목바 -->
    <div class="page-titlebar">
      <h2>매출실적관리</h2>
      <div class="btn-group">
        <span class="text-link" onclick="search(document.getElementById('searchForm'))">
          <i class="fi fi-rr-search"></i> 검색
        </span>
      </div>
    </div>

    <!-- 검색영역 -->
    <form id="searchForm">
      <div class="filter-box">
        <div class="form-group">
          <label>사용자 ID</label>
          <select name="user_id">
            <option value="">-- 사용자 선택 --</option>
            <c:forEach var="emp" items="${userList}">
              <option value="${emp.user_id}">${emp.user_id} (${emp.user_name})</option>
            </c:forEach>
          </select>
        </div>
        <div class="form-group">
          <label>사원명</label>
          <input type="text" name="user_name">
        </div>
        <div class="form-group">
          <label>거래처명</label>
          <input type="text" name="business_name">
        </div>
        <div class="form-group">
          <label>시작일</label>
          <input type="date" name="start_date">
        </div>
        <div class="form-group">
          <label>종료일</label>
          <input type="date" name="end_date">
        </div>
       
      </div>
    </form>

    <!-- 테이블 영역 -->
    <div id="sale_list" class="table-wrap">
      <!-- Ajax로 검색 결과가 들어옵니다 -->
    </div>
  </div>
</div>
</body>
</html>
