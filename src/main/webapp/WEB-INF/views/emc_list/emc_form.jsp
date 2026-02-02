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
    <title>비상연락망 등록/수정</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
     <link rel="stylesheet" href="/erp/resources/css/emcform.css" />
</head>
<body>

	<div class="main">
		<div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
		
		<div class="content">
		    <h2 style="text-align:center;">비상연락망 ${vo == null ? '등록' : '수정'}</h2>
		
		    <form action="${vo == null ? 'emc_insert.do' : 'emc_update.do'}" method="post">
		
		        <div>
		            <label>사원 ID</label><br>
		            <input type="text" name="user_id" value="${vo.user_id}" ${vo != null ? 'readonly' : ''} required><br><br>
		        </div>
		        <div>
		            <label>핸드폰</label><br>
		            <input type="text" name="phone_number" value="${vo.phone_number}" required><br><br>
		        </div>
		        <div>
		            <label>가족 정보</label><br>
		            <input type="text" name="parents_info" value="${vo.parents_info}" ><br><br>
		        </div>
		        <div>
		            <label>배우자 정보</label><br>
		            <input type="text" name="spouse_info" value="${vo.spouse_info}" ><br><br>
		        </div>
		        <div>
		            <label>비고</label><br>
		            <input type="text" name="remark" value="${vo.remark}" ><br><br>
		        </div>
		
		        <div style="text-align:center;">
		            <button type="submit">${vo == null ? '등록' : '수정'}</button>
		            <a href="emc_list.do">취소</a>
		            
		        </div>
		    </form>
		  </div>
		  
	</div>

</body>
</html>
