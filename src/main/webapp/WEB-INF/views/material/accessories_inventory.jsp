<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>악세사리 인벤토리 관리</title>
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

			<div class="page-titlebar"> 악세사리 인벤토리 관리</div>

			<!-- 등록 폼 -->
			<form action="insert_accessory_inventory.do" method="post"
				class="form-inline">
				<input name="model_id" placeholder="모델ID" required /> <input
					name="accessories_id" placeholder="악세사리ID" required /> <input
					name="acc_amount" placeholder="수량" type="number" required /> <input
					name="unit" placeholder="단위" /> <input name="acc_safety_amount"
					placeholder="안전재고" type="number" required /> <input
					name="acc_tiq_amount" placeholder="투입예정" type="number" />
				<button type="submit">등록</button>
			</form>

			<!-- 테이블 -->
			<table>
				<thead>
					<tr>
						<th>모델ID</th>
						<th>악세사리ID</th>
						<th>수량</th>
						<th>단위</th>
						<th>안전재고</th>
						<th>투입예정</th>
						<th>수정</th>
						<th>삭제</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="vo" items="${acc_inventory_list}">
						<tr>
							<!-- 각각 td에 input 박스 -->
							<td>${vo.model_id}</td>
							<td>${vo.accessories_id}</td>
							<td><input type="number" name="acc_amount"
								value="${vo.acc_amount}"
								form="form_${vo.model_id}_${vo.accessories_id}"
								style="width: 80px;"></td>
							<td><input type="text" name="unit" value="${vo.unit}"
								form="form_${vo.model_id}_${vo.accessories_id}"
								style="width: 60px;"></td>
							<td><input type="number" name="acc_safety_amount"
								value="${vo.acc_safety_amount}"
								form="form_${vo.model_id}_${vo.accessories_id}"
								style="width: 80px;"></td>
							<td><input type="number" name="acc_tiq_amount"
								value="${vo.acc_tiq_amount}"
								form="form_${vo.model_id}_${vo.accessories_id}"
								style="width: 80px;"></td>

							<!-- 수정 -->
							<td>
								<form id="form_${vo.model_id}_${vo.accessories_id}"
									action="update_accessory_inventory.do" method="post">
									<input type="hidden" name="model_id" value="${vo.model_id}" />
									<input type="hidden" name="accessories_id"
										value="${vo.accessories_id}" />
									<button type="submit">수정</button>
								</form>
							</td>

							<!-- 삭제 -->
							<td>
								<form action="delete_accessory_inventory.do" method="post">
									<input type="hidden" name="model_id" value="${vo.model_id}" />
									<input type="hidden" name="accessories_id"
										value="${vo.accessories_id}" />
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
