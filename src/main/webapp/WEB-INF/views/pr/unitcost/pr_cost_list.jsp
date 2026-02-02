<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
		<script>
			alert("로그인 후 이용하세요");
			location.href="${pageContext.request.contextPath}/login.do";
		</script>
</c:if>
	
	    <c:forEach var="cost" items="${vw_cost}" varStatus="status">
	        <tr>
	        	<td><input type="checkbox" class="checkedBox"></td>
				<td ondblclick="m_sel('${cost.model_id}')"><input type="text" name="updateList[${status.index}].model_id" value="${cost.model_id}" /></td>
				<td ondblclick="m_sel('${cost.model_id}')"><input type="text" name="updateList[${status.index}].model_name" value="${cost.model_name}"/></td>
				<td><input type="text" name="updateList[${status.index}].business_id" value="${cost.business_id}"/></td>
				<td><input type="text" name="updateList[${status.index}].unit" value="${cost.unit}" /></td>
				<td><input type="text" name="updateList[${status.index}].procurement" value="${cost.procurement}" /></td>
				<td><input type="text" name="updateList[${status.index}].currency" value="${cost.currency}" /></td>
				<td><input type="text" name="updateList[${status.index}].cost" value="${cost.cost}" /></td>
				<td><input type="text" name="validfrom" value="${cost.validfrom}" readonly /></td>
				<td><input type="text" name="user_name" value="${cost.user_name}" readonly /></td>
				<td style="display: none;">
					<input name="updateList[${status.index}].cost_idx" type="text" value="${cost.cost_idx }">
	            	<input name="updateList[${status.index}].user_id" type="text" value="${cost.user_id }">
				</td>
			</tr>
		</c:forEach>
