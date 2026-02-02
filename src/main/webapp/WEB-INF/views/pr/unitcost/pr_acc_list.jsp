<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
    <script>
        alert("로그인 후 이용하세요");
        location.href="${pageContext.request.contextPath}/login.do";
    </script>
</c:if>
			<colgroup>
                <col style="width:3%;">
                <col style="width:8%;">
                <col style="width:22%;">
                <col style="width:7%;">
                <col style="width:8%;">
                <col style="width:8%;">
                <col style="width:8%;">
                <col style="width:13%;">
                <col style="width:10%;">
                <col style="width:13%;">
            </colgroup>	
<c:forEach var="cost" items="${vw_acc_cost}" varStatus="status">
    <tr>
        <!-- 삭제 체크 -->
        <td><input type="checkbox" class="checkedBox"></td>
        <!-- 악세사리코드 -->
        <td ondblclick="m_sel('${cost.model_id}')">
            <input type="text" name="updateList[${status.index}].model_id" value="${cost.model_id}" />
        </td>
        <!-- 악세사리명 -->
        <td ondblclick="m_sel('${cost.model_id}')">
            <input type="text" name="updateList[${status.index}].model_name" value="${cost.model_name}" />
        </td>
        <!-- 거래처 -->
        <td>
            <input type="text" name="updateList[${status.index}].business_id" value="${cost.business_id}" />
        </td>
        <!-- 단위 -->
        <td>
            <input type="text" name="updateList[${status.index}].unit" value="${cost.unit}" />
        </td>
        <!-- 내외자 -->
        <td>
            <input type="text" name="updateList[${status.index}].procurement" value="${cost.procurement}" />
        </td>
        <!-- 통화 -->
        <td>
            <input type="text" name="updateList[${status.index}].currency" value="${cost.currency}" />
        </td>
        <!-- 단가 -->
        <td>
            <input type="text" name="updateList[${status.index}].cost" value="${cost.cost}" />
        </td>
        <!-- 적용일자 -->
        <td>
            <input type="text" name="validfrom" value="${cost.validfrom}" readonly />
        </td>
        <!-- 최종작업자 -->
        <td>
            <input type="text" name="user_name" value="${cost.user_name}" readonly />
        </td>

        <!-- 숨김 필드 (cost_idx, user_id) -->
        <td style="display:none;">
            <input name="updateList[${status.index}].cost_idx" type="text" value="${cost.cost_idx}">
            <input name="updateList[${status.index}].user_id" type="text" value="${cost.user_id}">
        </td>
    </tr>
</c:forEach>
