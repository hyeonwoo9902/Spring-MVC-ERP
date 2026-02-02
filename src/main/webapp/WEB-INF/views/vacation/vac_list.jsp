<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
	<title>휴가 목록</title>
	<link rel="stylesheet" href="/erp/resources/css/reset.css" />
	<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
	<link rel="stylesheet" href="/erp/resources/css/user/vac_list.css" />
	<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">
	
		
</head>
<body>
<div class="main">
	<div class="sidebar">
		<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
	</div>

	<div class="content">
		<!-- ✅ 제목바 -->
		<div class="page-titlebar">
			<h2>휴가신청</h2>
			<div class="btn-group">
				<a href="/erp/vacation_form.do">
					<button type="button"><i class="fi fi-rs-add-document"></i> 휴가신청</button>
				</a>
			</div>
		</div>

		<!-- ✅ 테이블 영역 -->
		<div class="member-table-wrapper">
			<table>
				<thead>
					<tr>
						<th>휴가ID</th>
						<th>사원ID</th>
						<th>휴가종류</th>
						<th>사유</th>
						<th>휴가시작</th>
						<th>휴가종료</th>
						<th>총일수</th>
						<th>관리</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="vo" items="${list}">
						<tr>
							<td>${vo.vacation_id}</td>
							<td>${vo.user_id}</td>
							<td>${vo.vac_type}</td>
							<td>${vo.remark}</td>
							<td><fmt:formatDate value="${vo.start_date}" pattern="yyyy-MM-dd"/></td>
							<td><fmt:formatDate value="${vo.end_date}" pattern="yyyy-MM-dd"/></td>
							<td>${vo.total_days}</td>
							<td>
								<a href="vacation_form.do?user_id=${vo.user_id}">
									<button type="button">수정</button>
								</a>
								<form action="vacation_delete.do" method="post" style="display:inline;">
									<input type="hidden" name="vacation_id" value="${vo.vacation_id}">
									<button type="submit" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</button>
								</form>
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
