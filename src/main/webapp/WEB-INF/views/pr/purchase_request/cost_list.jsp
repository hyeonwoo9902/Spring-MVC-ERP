<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
		<script>
			alert("로그인 후 이용하세요");
			location.href="${pageContext.request.contextPath}/login.do";
		</script>
</c:if>
<!DOCTYPE html>
<html>
<c:forEach var="cost" items="${prCostViewList }">
	<tr ondblclick="selectItem('${cost.model_id}', '${cost.model_name}',
								'${cost.business_id}', '${cost.unit}',
								'${cost.procurement}', '${cost.currency}', 
								'${cost.cost}')">
		<td>${cost.model_id }</td>
		<td>${cost.model_name }</td>
		<td>${cost.business_id }</td>
		<td>${cost.unit }</td>
		<td>${cost.procurement }</td>
		<td>${cost.currency }</td>
		<td>${cost.cost }</td>
	</tr>
</c:forEach>
</html>