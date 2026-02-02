<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
		<script>
			alert("로그인 후 이용하세요");
			location.href="${pageContext.request.contextPath}/login.do";
		</script>
</c:if>
<c:forEach var="pr" items="${prList}">
	<tr ondblclick="viewDetail('${pr.pr_idx}')">
		<td>${pr.pr_idx}</td>
		<td>${pr.request_date}</td>
		<td>${pr.department_name}</td>
		<td>${pr.user_id}</td>
		<td>${pr.model_name}</td>
		<td>${pr.model_id}</td>
		<td>${pr.total_amount}</td>
		<td>${pr.total_price}</td>
		<td>${pr.business_id}</td>
		<td>${pr.procurement}</td>
		<td>${pr.currency}</td>
		<td>${pr.pr_status}</td>
	</tr>
</c:forEach>