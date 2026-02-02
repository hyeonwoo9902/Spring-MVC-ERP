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
<title>사용자 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
<link rel="stylesheet" href="/erp/resources/css/user/employees.css"/>
<!-- 이모지 아이콘 -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">

<!-- Ajax사용을 위한 js 등록 -->	
<script src="/erp/resources/js/httpRequest.js"></script>


<script>
let UserColumn = '';
let UserOrder = 'asc';

function Userby(column){
    if(UserColumn == column){
        UserOrder = UserOrder == 'asc' ? 'desc':'asc';
    }else{
        UserColumn = column;
        UserOrder = 'asc';
    }
    userSearch();
}

function userSearch(){
    let url = "${pageContext.request.contextPath}/user_search.do";
    let param = "sortCol="+UserColumn+"&sortDir="+UserOrder;
    sendRequest(url,param,userResultFn,"post");
}

function userResultFn(){
    if(xhr.readyState == 4 && xhr.status == 200){
        let data = xhr.responseText.trim();
        document.querySelector("#user_tbody").innerHTML = data;
    }
}
</script>
</head>
<body>

<div class="main">
  <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
  <div class="content">
    <!-- ✅ 제목바 -->
    <div class="page-titlebar">
      <h2>사내 연락망</h2>
      <div class="btn-group">
        <button onclick="userSearch()"><i class="fi fi-rs-search"></i> 검색</button>
      </div>
    </div>

    <!-- ✅ 테이블 -->
    <div class="member-table-wrapper">
      <table>
        <thead>
          <tr>
            <th>사용자ID</th>
            <th>이름</th>
            <th onclick="Userby('department_id')" style="cursor:pointer;">부서 ▲▼</th>
            <th>사번</th>
            <th>Email</th>
            <th>직급</th>
            <th>핸드폰</th>
            <th>사무실번호</th>
            <th>호봉</th>
            <th>직책</th>
            <th>입사일</th>
          </tr>
        </thead>
        <tbody id="user_tbody">
          <jsp:include page="user_table.jsp"/>
        </tbody>
      </table>
    </div>
  </div>
</div>

</body>
</html>
