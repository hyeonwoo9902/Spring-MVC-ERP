<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>모델 자재 인벤토리 관리</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background: #f8f9fa;
	color: #232323;
	margin: 0;
	padding: 0;
}
.main {
	display: flex;
	min-height: 100vh;
}
.sidebar {
	width: 240px;
	background-color: #2d3748;
	color: #fff;
}
.content {
	flex: 1;
	padding: 20px;
}
.page-titlebar {
	background-color: #4a5568;
	color: #fff;
	padding: 12px 20px;
	font-size: 20px;
	font-weight: bold;
	border-radius: 4px 4px 0 0;
	margin-bottom: 10px;
}
table {
	width: 100%;
	border-collapse: collapse;
	text-align: center;
	margin-bottom: 30px;
}
th, td {
	border: 1px solid #ccc;
	padding: 8px;
}
th {
	background: #4a5568;
	color: #fff;
}
tbody tr:hover {
	background: #eef3f9;
}
.form-inline {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-bottom: 20px;
}
.form-inline input {
	padding: 6px 10px;
}
.form-inline button {
	background: #4a5568;
	color: white;
	border: none;
	padding: 6px 14px;
	cursor: pointer;
}
.form-inline button:hover, .content button:hover {
	background: #2d3748;
}
</style>
</head>
<body>

<div class="main">

	<!-- ✅ 사이드바 -->
	<div class="sidebar">
		<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp"%>
	</div>

	<!-- ✅ 콘텐츠 영역 -->
	<div class="content">

		<div class="page-titlebar"> 모델 자재 인벤토리 관리</div>

		<!-- 등록 폼 -->
		<form action="insert_model_inventory.do" method="post" class="form-inline">
			<input name="model_id" placeholder="모델 ID" required />
			<input name="month_inv_idx" placeholder="자재 ID" required />
			<input name="amount" type="number" placeholder="수량" required />
			<input name="unit" placeholder="단위" />
			<input name="safety_amount" type="number" placeholder="안전재고" required />
			<input name="tiq_amount" type="number" placeholder="투입예정" />
			<button type="submit">등록</button>
		</form>

		<!-- 테이블 -->
		<table>
			<thead>
				<tr>
					<th>모델 ID</th>
					<th>자재 ID</th>
					<th>수량</th>
					<th>단위</th>
					<th>안전재고</th>
					<th>투입예정</th>
					<th>수정</th>
					<th>삭제</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="vo" items="${model_inventory_list}">
					<tr>
						<form action="update_model_inventory.do" method="post">
							<td><input type="hidden" name="model_id" value="${vo.model_id}" />${vo.model_id}</td>
							<td><input type="hidden" name="month_inv_idx" value="${vo.month_inv_idx}" />${vo.month_inv_idx}</td>
							<td><input type="number" name="amount" value="${vo.amount}" style="width: 80px;" /></td>
							<td><input type="text" name="unit" value="${vo.unit}" style="width: 60px;" /></td>
							<td><input type="number" name="safety_amount" value="${vo.safety_amount}" style="width: 80px;" /></td>
							<td><input type="number" name="tiq_amount" value="${vo.tiq_amount}" style="width: 80px;" /></td>
							<td><button type="submit">수정</button></td>
						</form>
						<td>
							<form action="delete_model_inventory.do" method="post">
								<input type="hidden" name="model_id" value="${vo.model_id}" />
								<input type="hidden" name="month_inv_idx" value="${vo.month_inv_idx}" />
								<button type="submit">삭제</button>
							</form>
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>

	</div>
</div>

</body>
</html>
