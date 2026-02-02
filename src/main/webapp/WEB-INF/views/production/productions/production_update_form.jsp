<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>생산 정보 수정</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<style>
    .content { padding: 24px; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
    input[type="text"], input[type="number"], input[type="date"], textarea {
        width: 100%; padding: 6px;
    }
    .form-btns { margin-top: 20px; text-align: right; }
</style>
</head>
<body>
	<div class="main">
		<div class="sidebar">
			<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
		</div>
		<div class="content">
			<h2>생산 수정</h2>
			<form action="production_update.do" method="post">
				<input type="hidden" name="production_id" value="${production.production_id}" />
				<input type="hidden" name="plan_id" value="${production.plan_id}" />
				<input type="hidden" name="model_id" value="${production.model_id}" />
				<input type="hidden" name="user_id" value="${production.user_id}" />

				<table>
					<tr>
						<th>생산 ID</th>
						<td>${production.production_id}</td>
					</tr>
					<tr>
						<th>계획 ID</th>
						<td>${production.plan_id}</td>
					</tr>
					<tr>
						<th>모델 ID</th>
						<td>${production.model_id}</td>
					</tr>
					<tr>
						<th>생산일자</th>
						<td>
							<input type="date" name="production_date" value="${production.production_date}" required />
						</td>
					</tr>
					<tr>
						<th>생산 수량</th>
						<td><input type="number" name="production_ea" value="${production.production_ea}" required /></td>
					</tr>
					<tr>
						<th>비고</th>
						<td><textarea name="remark">${production.remark}</textarea></td>
					</tr>
				</table>

				<div class="form-btns">
					<button type="submit">수정 완료</button>
					<button type="button" onclick="history.back()">취소</button>
				</div>
			</form>
		</div>
	</div>
</body>
</html>
