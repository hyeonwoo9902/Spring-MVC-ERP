<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body>
		<table border="1">
			<tr>
				<th>모델아이디</th>
				<th>현재고</th>
				<th>단위</th>
				<th>수정날짜</th>
			</tr>
			<c:forEach var="invenVO" items="${invenList }">
				<tr>
					<td></td>
				</tr>
			</c:forEach>
		</table>
	</body>
</html>