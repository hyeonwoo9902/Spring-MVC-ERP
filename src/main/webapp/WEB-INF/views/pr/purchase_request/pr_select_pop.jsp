<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:if test="${ empty sessionScope.loginUser }">
	<script>
		alert("로그인 후 이용하세요");
		location.href = "${pageContext.request.contextPath}/login.do";
	</script>
</c:if>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>단가 선택</title>
	<script src="/erp/resources/js/httpRequest.js"></script>
	<style>
		body {
			font-family: "Segoe UI", sans-serif;
			padding: 20px;
		}
		table {
			width: 100%;
			border-collapse: collapse;
			margin-top: 10px;
		}
		th, td {
			border: 1px solid #ccc;
			padding: 8px;
			text-align: center;
		}
		th {
			background-color: #f0f0f0;
		}
	</style>
	<script>
		function searchCost(f) {
			let url = "search_select.do";
			let param = "search_text=" + encodeURIComponent(f.search_text.value) +
			            "&type=" + encodeURIComponent(f.type.value);
			sendRequest(url, param, searchResultFn, "post");
		}

		function searchResultFn() {
			if (xhr.readyState == 4 && xhr.status == 200) {
				document.getElementById("list_body").innerHTML = xhr.responseText;
			}
		}

		function selectItem(model_id, model_name, business_id, unit, procurement, currency, cost) {
			if (window.opener && !window.opener.closed) {
				window.opener.setSelectedItem(model_id, model_name, business_id, unit, procurement, currency, cost);
				window.close();
			}
		}
	</script>
</head>
<body>
	<h3>단가 선택</h3>
	<form onsubmit="return false;">
		<input type="text" name="search_text" placeholder="품번 또는 품명" oninput="searchCost(this.form)">
		<select name="type" onchange="searchCost(this.form)">
			<option value="">전체</option>
			<option value="MODEL">모델</option>
			<option value="ACC">악세사리</option>
		</select>
	</form>

	<table>
		<thead>
			<tr>
				<th>품번</th>
				<th>품명</th>
				<th>구매거래처</th>
				<th>단위</th>
				<th>내외자구분</th>
				<th>통화</th>
				<th>단가</th>
			</tr>
		</thead>
		<tbody id="list_body">
			<jsp:include page="cost_list.jsp"/>
		</tbody>
	</table>
</body>
</html>
