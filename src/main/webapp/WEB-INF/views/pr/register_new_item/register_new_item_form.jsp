<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>신규품목자동생성(대표품목)</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/pr/register_new_item.css" />
<script src="/erp/resources/js/httpRequest.js"></script>
<script>
	let currentCategorySelect = null;
	let insertModelRowIndex = 0;

	function addGroup() {
		const container = document.getElementById("inputContainer");
		const group = container.children[0].cloneNode(true);

		group.querySelectorAll("input, select").forEach(function(el) {
			el.value = "";
			el.selectedIndex = 0;
			el.removeAttribute("name");
		});

		container.appendChild(group);
		updateIndexes();
	}

	function removeGroup(btn) {
		const container = document.getElementById("inputContainer");
		if (container.children.length > 1) {
			btn.closest(".input-group").remove();
			updateIndexes();
		} else {
			alert("최소 1개는 유지되어야 합니다.");
		}
	}

	function updateIndexes() {
		const groups = document.querySelectorAll('#inputContainer .input-group');
		groups.forEach(function(group, idx) {
			group.querySelectorAll('[data-name]').forEach(function(el) {
				const field = el.getAttribute('data-name');
				el.setAttribute('name', "insertList[" + idx + "]." + field);
			});
		});
		insertModelRowIndex = groups.length;
	}

	function validateAndSubmit() {
		updateIndexes(); // 반드시 먼저 실행

		const groups = document.querySelectorAll('#inputContainer .input-group');
		let isValid = true;

		for (let i = 0; i < groups.length; i++) {
			const group = groups[i];
			const category = group.querySelector('[data-name="category"]');
			const series = group.querySelector('[data-name="series_id"]');
			const modelName = group.querySelector('[data-name="model_name"]');

			if (!category.value || !series.value || !modelName.value.trim()) {
				alert((i + 1) + "번째 행의 필수 항목(카테고리, 시리즈, 모델 이름)을 입력해주세요.");
				isValid = false;
				break;
			}
		}

		if (isValid) {
			updateIndexes(); // 보장 차원에서 재호출
			document.getElementById("modelForm").submit();
		}
	}

	function getSeries(selectEl) {
		currentCategorySelect = selectEl;

		if (!selectEl.value) return;

		let url = "get_series.do";
		let param = "category_id=" + encodeURIComponent(selectEl.value);
		sendRequest(url, param, resultFn, "post");
	}

	function resultFn() {
		if (xhr.readyState === 4 && xhr.status === 200) {
			let data = xhr.responseText;
			let json = new Function("return " + data)();

			if (!currentCategorySelect) return;

			const group = currentCategorySelect.closest(".input-group");
			const seriesSelect = group.querySelector('[data-name="series_id"]');

			seriesSelect.innerHTML = "<option value=''>선택</option>";

			json.forEach(function(item) {
				const option = document.createElement("option");
				option.value = item.series_id;
				option.textContent = item.series_name;
				seriesSelect.appendChild(option);
			});
		}
	}

	window.onload = function () {
		updateIndexes();
	};
</script>

</head>
<body>
<div class="main">
	<c:if test="${not empty msg}">
	    <script>
	        alert('${msg}');
	    </script>
	</c:if>
	<!-- 사이드바 -->
	<div class="sidebar">
		<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
	</div>

	<!-- 콘텐츠 -->
	<div class="content">
	  <div class="page-titlebar">
		<h2 class="page-title">신규품목자동생성(대표품목)</h2>
		
		<div class="btn-group">
		<input type="button" class="add-btn" onclick="addGroup()" value="+ 행 추가" />
		<input type="button" class="btn-blue" style="margin-left: 10px;" onclick="validateAndSubmit()" value="품목 전체 생성" />
		</div>
		
	  </div>	
		<!-- 다중입력 폼 -->
		<form id="modelForm" action="insert_item.do" method="post">
			<div id="inputContainer">
				<div class="input-group">
					<div class="form-grid">
						<label>카테고리</label>
						<select data-name="category" onchange="getSeries(this)">
							<option value="">선택</option>
							<c:forEach var="category" items="${categories}">
								<option value="${category.category_id}">${category.category_name}</option>
							</c:forEach>
						</select>

						<label>시리즈</label>
						<select data-name="series_id">
							<option value="">선택</option>
						</select>

						<label>모델 이름</label>
						<input type="text" data-name="model_name" />

						<label>모델 정보</label>
						<input type="text" data-name="model_info" />

						<label>품목상태</label>
						<select data-name="item_status">
							<option value="사용">사용</option>
							<option value="미사용">미사용</option>
						</select>
					</div>
					<button type="button" class="remove-btn" onclick="removeGroup(this)">삭제</button>
				</div>
			</div>
		</form>
	</div>
</div>
</body>
</html>
