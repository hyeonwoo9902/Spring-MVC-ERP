<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <title>구매요청</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    
    <style>
    	body {
  font-family: "Segoe UI", sans-serif;
  background-color: #f8f9fa;
  color: #232323;
  margin: 0;
  padding: 0;
}

#main {
  display: flex;
  min-height: 100vh;
}

/* 사이드바는 고정 스타일 사용 */
.sidebar {
  width: 200px;
  background-color: #2f3542;
  color: #fff;
}

/* 콘텐츠 영역 */
#content {
  flex: 1;
  padding: 10px 5px;
}

/* 제목 스타일 */
h2 {
  font-size: 20px;
  background-color: #4a5568;
  color: #fff;
  padding: 10px 16px;
  border-radius: 4px;
  margin: 0 0 20px 0;
}

/* 입력 폼 */
.form-box {
  background: #fff;
  border: 1px solid #ccc;
  border-radius: 4px;
  padding: 20px;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 15px 20px;
  margin-bottom: 20px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.form-group label {
  font-size: 13px;
  font-weight: bold;
  margin-bottom: 6px;
  color: #232323;
}

.form-group input,
.form-group select {
  padding: 6px;
  font-size: 13px;
  border: 1px solid #ccc;
  border-radius: 3px;
  background-color: #fff;
}

/* 테이블 스타일 */
table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
  background-color: #fff;
  border: 1px solid #ccc;
}

thead {
  background-color: #f1f1f1;
}

th, td {
  border: 1px solid #ccc;
  padding: 6px;
  text-align: center;
}

tbody tr:hover {
  background-color: #e9f5ff;
}
    	
    </style>
  
</head>
<body>
	<div id="main">
	    <div class="sidebar">
	        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
	    </div>
	    <div id="content">
	        <h2>구매요청</h2>
	
	        <div class="form-box">
	            <div class="form-group">
	                <label>요청일</label>
	                <input type="date" name="req_date" value="2018-08-08">
	            </div>
	            <div class="form-group">
	                <label>요청번호</label>
	                <input type="text" name="req_no" value="${prDetail.get(0).pr_idx }">
	            </div>
	            <div class="form-group">
	                <label>요청부서</label>
	                <input type="text" name="dept_name" value="${dept_name }">
	            </div>
	            <div class="form-group">
	                <label>요청담당자</label>
	                <input type="text" name="manager_name" value="${user_name }">
	            </div>
	            <div class="form-group">
	                <label>구매요청구분</label>
	                <select name="request_type">
	                    <option value="내수수주" selected>내수수주</option>
	                    <option value="수출수주">수출수주</option>
	                </select>
	            </div>
	            <div class="form-group">
	                <label>구매요청유형</label>
	                <select name="request_subtype">
	                    <option value="">선택</option>
	                </select>
	            </div>
	        </div>
	
	        <table>
	            <thead>
	            <tr>
	                <th>품번</th>
	                <th>품명</th>
	                <th>단위</th>
	                <th>내외자구분</th>
	                <th>납기요청일</th>
	                <th>요청수량</th>
	                <th>통화</th>
	                <th>환율</th>
	                <th>단가</th>
	                <th>총액</th>
	            </tr>
	            </thead>
	            <tbody>
	            <c:forEach var="detailVO" items="${prDetail}">
					<tr>
						<td>${detailVO.model_name }</td>
						<td>${detailVO.model_id }</td>
						<td>${detailVO.unit }</td>
						<td>${detailVO.procurement }</td>
						<td>${detailVO.deli_date }</td>
						<td>${detailVO.amount }</td>
						<td>${detailVO.currency }</td>
						<td>${detailVO.exchange_rate }</td>
						<td>${detailVO.cost }</td>
						<td>${detailVO.cost * detailVO.amount }</td>
					</tr>
	            </c:forEach>
	            </tbody>
	        </table>
	    </div>
	</div>
</body>
</html>