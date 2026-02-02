<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
    <title>휴가 신청</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
    <link rel="stylesheet" href="/erp/resources/css/user/vacation_form.css" />
</head>
<body>
   
	<div class="main">
		<div class="sidebar"> <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
	    <form action="${vo != null ? 'vacation_update.do' : 'vacation_insert.do'}" method="post"
	          style="width:50%; margin: 30px auto; border:1px solid #ccc; padding:20px;">
	        
	        <h2 style="text-align:center;">휴가 신청 ${vo != null ? '수정' : ''}</h2>
	
	        <label>사용자 ID</label><br>
	        <select name="user_id" required>
			    <option value="">-- 사원 선택 --</option>
			    <c:forEach var="emp" items="${userList}">
			        <option value="${emp.user_id}" ${vo.user_id == emp.user_id ? 'selected' : ''}>
			            ${emp.user_id}
			        </option>
			    </c:forEach>
			</select><br><br>
	
	
	        <c:if test="${vo != null}">
	   			 <input type="hidden" name="vacation_id" value="${vo.vacation_id}" />
			</c:if>
	
	
	        <label>휴가 종류</label><br>
	        <input type="text" name="vac_type" value="${vo.vac_type}" required><br><br>
			
	        <label>사유</label><br>
	        <textarea name="remark" rows="3" cols="40">${vo.remark}</textarea><br><br>
	
	        <label>휴가 시작일</label><br>
	        <input type="date" name="start_date" value="${vo.start_date}" required><br><br>
	
	        <label>휴가 종료일</label><br>
	        <input type="date" name="end_date" value="${vo.end_date}" required><br><br>
	
	        <label>총 일수</label><br>
	        <input type="number" step="0.5" name="total_days" value="${vo.total_days}" required><br><br>
	
	        <div class="btns-row">
			    <button type="submit" class="btn">${vo != null ? '수정' : '신청'}하기</button>
			    <button type="button" class="btn cancel-btn" onclick="location.href='vac_list.do'">취소</button>
			</div>

	    </form>
	</div>
	    
</body>
</html>
