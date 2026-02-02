<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>공정관리</title>
	<link rel="stylesheet" href="/erp/resources/css/reset.css" />
	<link rel="stylesheet" href="/erp/resources/css/process/process.css" />
	<script>
		function updateStatus(processId, nextStatus) {
			if(confirm(nextStatus + " 처리하시겠습니까?")) {
				location.href = "update_process_status.do?process_id=" + processId + "&status=" + nextStatus;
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
			<h2>공정관리</h2>

			<!-- 🔍 검색 조건 -->
			<form id="searchForm" method="get" action="process_list.do">
				<label>모델명: <input type="text" name="model_name" /></label>
				<label>공정상태: 
					<select name="status">
						<option value="">전체</option>
						<option value="대기">대기</option>
						<option value="진행중">진행중</option>
						<option value="완료">완료</option>
					</select>
				</label>
				<button type="submit">검색</button>
			</form>

			<!-- 📋 공정 리스트 테이블 -->
			<table class="process-table">
				<thead>
					<tr>
						<th>생산ID</th>
						<th>공정단계</th>
						<th>기계ID</th>
						<th>시작시간</th>
						<th>상태</th>
						<th>처리</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="proc" items="${process_list}">
						<tr>
							<td>${proc.production_id}</td>
							<td>${proc.process_step}</td>
							<td>${proc.machine_id}</td>
							<td>${proc.start_time}</td>
							<td>${proc.status}</td>
							<td>
								<c:choose>
									<c:when test="${proc.status eq '대기'}">
										<button onclick="updateStatus('${proc.process_id}', '진행중')">시작</button>
									</c:when>
									<c:when test="${proc.status eq '진행중'}">
										<button onclick="updateStatus('${proc.process_id}', '완료')">완료</button>
									</c:when>
									<c:otherwise>
										완료됨
									</c:otherwise>
								</c:choose>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</div>

	
</body>
</html>
