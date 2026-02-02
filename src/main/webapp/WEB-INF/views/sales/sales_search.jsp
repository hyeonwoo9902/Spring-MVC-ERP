<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>   
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>     
    

<table class="sales-table">
	<thead>
		<tr>
			<th>사용자ID</th>
			<th>사원명</th>
			<th>거래처명</th>
			<th>매출발생일</th>
			<th onclick="salesby('sales_price')" style="cursor:pointer;">매출금액 ▲▼</th>
			<th>예상매출</th>
			<th onclick="salesby('achievement_rate')" style="cursor:pointer;">달성률 ▲▼</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="vo" items="${saleslist}">
			<tr>
				<td>${vo.user_id}</td>
				<td>${vo.user_name}</td>
				<td>${vo.business_name}</td>
				<td><fmt:formatDate value="${vo.sales_date}" pattern="yyyy-MM-dd" /></td>
				<td><fmt:formatNumber value="${vo.sales_price}" type="number"/>원</td>
				<td><fmt:formatNumber value="${vo.expected_price}" type="number"/>원</td>
				<td><fmt:formatNumber value="${vo.achievement_rate}" type="number" maxFractionDigits="1"/>%</td>
			</tr>
		</c:forEach>
	</tbody>
</table>
