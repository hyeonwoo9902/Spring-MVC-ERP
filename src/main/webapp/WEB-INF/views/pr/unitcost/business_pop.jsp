<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script>
			function selectBusiness(business_id) {
				if(window.opener && !window.opener.closed){
					window.opener.insertBusiness(business_id);
					window.close();
				}
			}
		</script>
	</head>
	<body>
		<table border="1">
			<thead>
				<tr>
					<th>거래처 ID</th>
					<th>거래처 이름</th>
					<th>국가</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="btobVO" items="${btobList }">
					<tr ondblclick="selectBusiness('${btobVO.business_id }')">
						<td>${btobVO.business_id }</td>
						<td>${btobVO.business_name }</td>
						<td>${btobVO.business_country }</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</body>
</html>