<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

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
<title>조직도</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
<link rel="stylesheet" href="/erp/resources/css/user/jogic.css" />
<!-- 이모지 아이콘 -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">

<script src="/erp/resources/js/httpRequest.js"></script>

<style>

</style>

<script>
window.addEventListener("DOMContentLoaded", function () {
  fetch("/erp/sidebar.do")
    .then(res => res.text())
    .then(data => document.getElementById("navbar").innerHTML = data);

  document.querySelector(".search-button").addEventListener("click", function () {
    const keyword = document.querySelector(".search-input").value.toLowerCase();
    const rows = document.querySelectorAll(".member-table-wrapper tbody tr");
    rows.forEach(row => {
      const text = row.innerText.toLowerCase();
      row.style.display = text.includes(keyword) ? "" : "none";
    });
  });
});

let JogicColumn = '';
let JogicOrder = 'asc';

function jogicby(column){
  if(JogicColumn == column){
    JogicOrder = JogicOrder == 'asc' ? 'desc': 'asc';
  } else {
    JogicColumn = column;
    JogicOrder = 'asc';
  }
  jogicSearch();
}

function jogicSearch(){
  let url = "jogic_search.do";
  let param = "sortCol="+JogicColumn +"&sortDir="+JogicOrder;
  sendRequest(url, param , jogicResultFn , "post");
}

function jogicResultFn(){
  if(xhr.readyState == 4 && xhr.status == 200){
    let data = xhr.responseText.trim();
    document.querySelector("#jogic_tbody").innerHTML = data;
  }
}
</script>
</head>

<body>
<div class="main">
  <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>

  <div class="content">
    <!-- 타이틀바 -->
    <div class="page-titlebar">
      <h2>조직도</h2>
      <div class="btn-group">
        <button type="button" class="search-button"><i class="fi fi-rr-search"></i> 검색</button>
        <button type="button" class="plain-btn" onclick="location.href='jogic_form.do'"><i class="fi fi-rs-add-document"></i> 등록</button>
      </div>
    </div>

    <!-- 검색창 -->
    <div class="search-box">
      <input type="text" class="search-input" placeholder="기관/부서/성명/전화번호 등 검색...">
    </div>

    <!-- 테이블 -->
    <div class="member-table-wrapper">
      <table>
        <thead>
          <tr>
            <th>사번</th>
            <th>이름</th>
            <th onclick="jogicby('department_id')" style="cursor:pointer;">부서 ▲▼</th>
            <th onclick="jogicby('position')" style="cursor:pointer;">직급 ▲▼</th>
            <th>사무실번호</th>
            <th>이메일</th>
            <th>관리</th>
          </tr>
        </thead>
        <tbody id="jogic_tbody">
          <jsp:include page="jogic_table.jsp"/>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
