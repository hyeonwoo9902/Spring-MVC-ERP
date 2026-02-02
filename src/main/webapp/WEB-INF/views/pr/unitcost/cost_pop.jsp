<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
	<title>품목 검색</title>
	<style>
		table.excel-style {
			width: 100%;
			border-collapse: collapse;
			table-layout: fixed;
			font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
			font-size: 14px;
		}
		table.excel-style th, table.excel-style td {
			border: 1px solid #ccc;
			padding: 8px;
			text-align: left;
			word-break: break-word;
		}
		table.excel-style th {
			background-color: #f2f2f2;
		}
		table.excel-style tr:hover {
			background-color: #f9f9f9;
		}
	</style>
	<script src="/erp/resources/js/httpRequest.js"></script>
	<script>
		// 기본 검색
		function search(f) {
			searchWithPage(1);
		}
		
		// 페이지 변경 시
		function searchWithPage(page) {
			let f = document.forms[0];
			let url = "search_model.do";
			let param =
				"search_text=" + encodeURIComponent(f.search_text.value) +
				"&sel_type=" + encodeURIComponent(f.sel_type.value) +
				"&page=" + page;
			sendRequest(url, param, resultFn, "post");
		}

		// Ajax 응답 처리
		function resultFn() {
			if (xhr.readyState == 4 && xhr.status == 200) {
				document.getElementById("list_body").innerHTML = xhr.responseText;
			}
		}

		// 모델 선택
		function sel_send(model_id, model_name) {
			if (window.opener && !window.opener.closed) {
				window.opener.insertModel(model_id, model_name);
				window.close();
			}
		}
	</script>
</head>
<body>
	<h2>품목 정보</h2>
	<form>
		<select name="sel_type">
			<option value="model_id">품번</option>
			<option value="model_name">품명</option>
		</select>
		<input name="search_text" oninput="search(this.form)">
	</form>

	<table class="excel-style" id="model_table">
		<tr>
			<th style="width: 10%;">품번</th>
			<th style="width: 20%;">품명</th>
			<th style="width: 25%;">제품 정보</th>
			<th style="width: 45%;">제품 스펙</th>
		</tr>
		<tbody id="list_body">
			<jsp:include page="model_list_search.jsp"/>
		</tbody>
	</table>
</body>
</html>
