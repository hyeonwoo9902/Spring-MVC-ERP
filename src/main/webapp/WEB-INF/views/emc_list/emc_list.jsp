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
<title>비상연락망 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/user/emc_list.css" />
<!-- 이모지 css -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">

</head>

<body>
<div class="main">
  <div class="sidebar"><jsp:include page="../sidebar/sidebar.jsp"/></div>

  <div class="content">
    <!-- 타이틀바 -->
    <div class="emc-headerbar">
      <h2>비상연락망 목록</h2>
      <a href="emc_insertform.do"><i class="fi fi-rs-add-document"></i> 등록</a>
    </div>

    <!-- 테이블 -->
    <div class="table-wrapper">
      <table>
        <thead>
          <tr>
            <th>사원ID</th>
            <th>핸드폰</th>
            <th>가족</th>
            <th>배우자</th>
            <th>비고</th>
            <th>관리</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="vo" items="${list}">
            <tr>
              <td>${vo.user_id}</td>
              <td>${vo.phone_number}</td>
              <td>${vo.parents_info}</td>
              <td>${vo.spouse_info}</td>
              <td>${vo.remark}</td>
              <td>
                <a href="emc_editform.do?user_id=${vo.user_id}">수정</a> |
                <a href="emc_delete.do?user_id=${vo.user_id}" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</a>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
