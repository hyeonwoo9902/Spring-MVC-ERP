<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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
<title>QA 전체 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/sale/btob.css" />
<link rel="stylesheet"
	href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet"
	href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">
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

.page-titlebar .btn-group {
	display: flex;
	align-items: center;
	gap: 12px;
}

button {
	background: none;
	border: none;
	padding: 0;
	margin: 0 6px;
	font-size: 16px;
	cursor: pointer;
	color: inherit;
}

.member-table-wrapper table {
	border-collapse: collapse;
	width: 100%;
	min-width: 800px;
}

.member-table-wrapper th, .member-table-wrapper td {
	border: 1px solid #ddd;
	padding: 8px 10px;
	font-size: 14px;
	text-align: center;
	white-space: nowrap;
}

.member-table-wrapper thead th {
	position: sticky;
	top: 0;
	z-index: 2;
	background: #f1f1f1;
	font-weight: bold;
}

.member-table-wrapper tr {
	background: #fff;
}

.member-table-wrapper table td button {
	background: none;
	border: none;
	padding: 0;
	margin: 0 4px;
	font-size: 14px;
	color: #232323;
	cursor: pointer;
}

.member-table-wrapper table td button:hover, .member-table-wrapper table td button:focus
	{
	background: none;
	border: none;
	outline: none;
	box-shadow: none;
	color: #232323;
}
/* === 모달 리디자인 === */
.modal {
	display: none;
	position: fixed;
	z-index: 10000;
	left: 0;
	top: 0;
	width: 100vw;
	height: 100vh;
	background: rgba(24, 32, 45, 0.26);
	animation: modalFadeIn 0.2s;
}

@
keyframes modalFadeIn {from { opacity:0
	
}

to {
	opacity: 1
}

}
.modal-content {
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 10px 36px 0 rgba(36, 39, 51, 0.2);
	width: 400px;
	max-width: 95vw;
	margin: 8% auto 0 auto;
	padding: 32px 24px 24px 24px;
	position: relative;
	transition: box-shadow 0.3s;
	
}

.modal-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 16px;
}

.modal-header h3 {
	font-size: 20px;
	margin: 0;
	color: #222;
	font-weight: 700;
}

.modal-close {
	font-size: 28px;
	color: #7b8794;
	cursor: pointer;
	background: none;
	border: none;
	padding: 2px 8px;
	border-radius: 4px;
	transition: background 0.2s, color 0.2s;
}

.modal-close:hover {
	background: #e2e8f0;
	color: #3182ce;
}

.modal-row {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 16px;
}

.modal-row label {
	min-width: 90px;
	font-weight: 600;
	color: #444;
}

.modal-row input[type="text"], .modal-row input[type="date"], .modal-row select
	{
	flex: 1;
	border: 1px solid #e2e8f0;
	border-radius: 6px;
	font-size: 15px;
	padding: 7px 10px;
	outline: none;
	background: #f9fafb;
	transition: border 0.2s, background 0.2s;
}

.modal-row input:focus, .modal-row select:focus {
	border: 1.2px solid #3182ce;
	background: #fff;
}

.modal-submit-btn {
	margin-top: 8px;
	width: 100%;
	background: #4a5568;
	color: #fff;
	font-weight: 700;
	font-size: 17px;
	border: none;
	border-radius: 6px;
	padding: 10px 0;
	transition: background 0.2s, box-shadow 0.2s;
	cursor: pointer;
	box-shadow: 0 2px 8px 0 rgba(48, 130, 206, 0.08);
}


</style>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
	<div class="main">
		<div class="sidebar">
			<%@ include file="/WEB-INF/views/sidebar/sidebar.jsp"%>
		</div>
		<div class="content">
			<div class="page-titlebar">
				<h2>QA 전체 목록</h2>
				<div class="btn-group">
					<button id="btnAdd">
						<i class="fi fi-rs-add-document"></i>등록
					</button>
					<button id="btnDelete">삭제</button>
				</div>
			</div>
			<div class="member-table-wrapper">
				<table>
					<thead>
						<tr>
							<th><input type="checkbox" id="checkAll" /></th>
							<th>qa_id</th>
							<th>result</th>
							<th>test_type</th>
							<th>test_date</th>
							<th>remark</th>
							<th>user_id</th>
							<th>model_id</th>
							<th>수정</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="vo" items="${list}">
							<tr>
								<td><input type="checkbox" class="chk" value="${vo.qa_id}" /></td>
								<td>${vo.qa_id}</td>
								<td>${vo.result}</td>
								<td>${vo.test_type}</td>
								<td><c:choose>
										<c:when test="${not empty vo.test_date}">
											<fmt:formatDate value="${vo.test_date}" pattern="yyyy-MM-dd" />
										</c:when>
										<c:otherwise>-</c:otherwise>
									</c:choose></td>
								<td>${vo.remark}</td>
								<td><c:forEach var="user" items="${userList}">
										<c:if test="${user.user_id eq vo.user_id}">
                                        ${user.user_id} (${user.user_name})
                                    </c:if>
									</c:forEach></td>
								<td>${vo.model_id}</td>
								<td>
									<button class="btnEdit" data-qa_id="${vo.qa_id}"
										data-result="${vo.result}" data-test_type="${vo.test_type}"
										data-test_date="<fmt:formatDate value='${vo.test_date}' pattern='yyyy-MM-dd'/>"
										data-remark="${vo.remark}" data-user_id="${vo.user_id}"
										data-model_id="${vo.model_id}">수정</button>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
	</div>

	<!-- 등록/수정 모달 (리디자인) -->
	<div id="qaModal" class="modal">
		<div class="modal-content">
			<div class="modal-header">
				<h3 id="modalTitle">QA 등록/수정</h3>
				<span class="modal-close" id="closeModal" title="닫기">&times;</span>
			</div>
			<form id="qaForm" method="post" autocomplete="off">
				<input type="hidden" name="qa_id" id="qa_id" />
				<div class="modal-row">
					<label for="result">결과</label> <select name="result" id="result"
						required>
						<option value="">선택</option>
						<option value="대기">대기</option>
						<option value="진행중">진행중</option>
						<option value="완료">완료</option>
						<option value="반려">반려</option>
					</select>
				</div>
				<div class="modal-row">
					<label for="test_type">테스트 유형</label> <select name="test_type"
						id="test_type" required>
						<option value="">선택</option>
						<option value="품질">품질</option>
						<option value="내구">내구</option>
						<option value="성능">성능</option>
						<option value="기타">기타</option>
					</select>
				</div>
				<div class="modal-row">
					<label for="test_date">테스트 날짜</label> <input type="date"
						name="test_date" id="test_date" />
				</div>
				<div class="modal-row">
					<label for="remark">비고</label> <input type="text" name="remark"
						id="remark" maxlength="100" />
				</div>
				<div class="modal-row">
					<label for="user_id">담당자</label> <select name="user_id"
						id="user_id" required>
						<option value="">선택</option>
						<c:forEach var="user" items="${userList}">
							<option value="${user.user_id}">${user.user_id}
								(${user.user_name})</option>
						</c:forEach>
					</select>
				</div>
				<div class="modal-row">
					<label for="model_id">모델ID</label> <select name="model_id"
						id="model_id" required>
						<option value="">선택</option>
						<c:forEach var="model" items="${modelList}">
							<option value="${model.model_id}">${model.model_id}</option>
						</c:forEach>
					</select>
				</div>
				<button type="submit" id="btnSubmit" class="modal-submit-btn">저장</button>
			</form>
		</div>
	</div>

	<script>
		$(function() {
			// 등록 버튼
			$("#btnAdd")
					.on(
							"click",
							function() {
								$("#qaForm")[0].reset();
								$("#qa_id").val("");
								$("#qaModal").show();
								$("#btnSubmit").text("등록");
								$("#modalTitle").text("QA 등록");
								$("#qaForm")
										.attr("action",
												"${pageContext.request.contextPath}/qa/insert.do");
							});

			// 수정 버튼
			$(".btnEdit")
					.on(
							"click",
							function() {
								$("#qa_id").val($(this).data("qa_id"));
								$("#result").val($(this).data("result"));
								$("#test_type").val($(this).data("test_type"));
								$("#test_date").val($(this).data("test_date"));
								$("#remark").val($(this).data("remark"));
								$("#user_id").val($(this).data("user_id"));
								$("#model_id").val($(this).data("model_id"));
								$("#qaModal").show();
								$("#btnSubmit").text("수정");
								$("#modalTitle").text("QA 수정");
								$("#qaForm")
										.attr("action",
												"${pageContext.request.contextPath}/qa/update.do");
							});

			// 모달 닫기
			$("#closeModal").on("click", function() {
				$("#qaModal").hide();
			});

			// ESC로 모달 닫기
			$(document).on("keydown", function(e) {
				if (e.key === "Escape") {
					$("#qaModal").hide();
				}
			});

			// 모달 바깥 클릭 시 닫기
			$(".modal").on("mousedown", function(e) {
				if ($(e.target).is(".modal")) {
					$("#qaModal").hide();
				}
			});

			// 전체 선택
			$("#checkAll").on("click", function() {
				$(".chk").prop("checked", this.checked);
			});

			// 삭제
			$("#btnDelete")
					.on(
							"click",
							function() {
								var checked = $(".chk:checked");
								if (checked.length == 0) {
									alert("삭제할 항목을 선택하세요.");
									return;
								}
								if (confirm("정말 삭제하시겠습니까?")) {
									var ids = [];
									checked.each(function() {
										ids.push($(this).val());
									});
									var form = $(
											"<form>",
											{
												"method" : "post",
												"action" : "${pageContext.request.contextPath}/qa/delete.do"
											});
									$.each(ids, function(i, v) {
										form.append($("<input>", {
											"type" : "hidden",
											"name" : "qa_id_list",
											"value" : v
										}));
									});
									$(document.body).append(form);
									form.submit();
								}
							});
		});
	</script>
</body>
</html>
