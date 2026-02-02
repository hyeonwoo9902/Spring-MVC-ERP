<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>자재 현황</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<!-- 이모지 아이콘 -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">
<script src="/erp/resources/js/httpRequest.js"></script>
<style>
	.page-titlebar {
	  display: flex;
	  justify-content: space-between;
	  align-items: center;
	  background: #4a5568;
	  color: #fff;
	  padding: 12px 20px;
	  border-radius: 4px 4px 0 0;
	}
	input[type="button"] {
	  background: none;
	  border: none;
	  color: #fff;
	  font-size: 14px;
	  cursor: pointer;
	  padding: 0;
	}
	button{
			  background: none;
			  border: none;
			  color: #232323;
			  font-size: 14px;
			  cursor: pointer;
			  padding: 0;
	}
	.btn-group {
	  display: flex;
	  gap: 10px;
	}
    h2 {
        font-size: 20px;
        color: #fff;
        margin-bottom: 10px;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        text-align: center;
    }
    th, td {
        border: 1px solid #ccc;
        padding: 6px 10px;
    }
    th {
        background-color: #4a5568;
        color: #fff;
    }
    tbody tr:hover {
        background-color: #f1f5f9;
    }
</style>
<script>
	function m_sel(search_text) {
		let url = "search_material.do";
		let param = "search_text=" + search_text;
		sendRequest(url, param, resultFn, "post");
	}
	function resultFn() {
		if (xhr.readyState === 4 && xhr.status === 200) {
			document.getElementById("material_tbody").outerHTML = xhr.responseText;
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
		
		 <div class="page-titlebar">
			<h2> 자재 현황</h2>
			<div class="btn-group">
			<input type="button" onclick="location.href='accessories_inventory.do'" value="악세사리 재고 등록">
			<input type="button" onclick="location.href='model_inventory.do'" value="모델 재고 등록">
		  	</div>
		  </div>
			<div style="text-align: right; margin-bottom: 10px;">
				<input type="text" id="search_text" placeholder="자재명 또는 코드 검색"
					onkeydown="if(event.keyCode==13) m_sel(this.value)">
				<button
					onclick="m_sel(document.getElementById('search_text').value)">
					<i class="fi fi-rr-search"></i>
					</button>
			</div>
		  	
			<table>
				<thead>
					<tr>
						<th>자재유형</th>
						<th>자재코드</th>
						<th>자재명</th>
						<th>단위</th>
						<th>현재수량</th>
						<th>구매입고예정</th>
						<th>생산입고예정</th>
						<th>출고예정</th>
						<th>안전재고</th>
					</tr>
				</thead>
				<jsp:include page="/WEB-INF/views/material/material_search_result.jsp" />

			</table>
		</div>
	</div>
</body>
</html>
