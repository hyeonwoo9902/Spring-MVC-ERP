<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:if test="${ empty sessionScope.loginUser }">
	<script>
		alert("로그인 후 이용하세요");
		location.href="${pageContext.request.contextPath}/login.do";
	</script>
</c:if>

<!-- 모델 리스트 출력 -->
<c:forEach var="info" items="${model_info}">
	<tr ondblclick="sel_send('${info.model_id}', '${info.model_name}')">
		<td>${info.model_id}</td>
        <td>${info.model_name}</td>
        <td>${info.model_info}</td>
        <td>
            <c:out value="${fn:replace(info.model_options, ' | ', '<br/>')}" escapeXml="false"/>
        </td>
	</tr>
</c:forEach>

<!-- 페이징 영역 -->
<%
    int currentPage = (Integer)request.getAttribute("currentPage");
    int totalPage = (Integer)request.getAttribute("totalPage");
    int pageGroupSize = 10;

    int groupStart = ((currentPage - 1) / pageGroupSize) * pageGroupSize + 1;
    int groupEnd = groupStart + pageGroupSize - 1;
    if (groupEnd > totalPage) groupEnd = totalPage;
%>

<c:if test="${totalPage > 1}">
<tr>
	<td colspan="4" style="text-align:center;">
		<div class="pagination">

			<%-- 이전 그룹 화살표 --%>
			<% if (groupStart > 1) { %>
				<a href="#" onclick="searchWithPage(<%= groupStart - 1 %>); return false;">&lt;</a>
			<% } %>

			<%-- 페이지 번호 출력 --%>
			<% for (int p = groupStart; p <= groupEnd; p++) { %>
				<a href="#" onclick="searchWithPage(<%= p %>); return false;"
				   style="margin:0 5px; text-decoration:none; font-weight:<%= (p == currentPage ? "bold" : "normal") %>;">
					<%= p %>
				</a>
			<% } %>

			<%-- 다음 그룹 화살표 --%>
			<% if (groupEnd < totalPage) { %>
				<a href="#" onclick="searchWithPage(<%= groupEnd + 1 %>); return false;">&gt;</a>
			<% } %>

		</div>
	</td>
</tr>
</c:if>
