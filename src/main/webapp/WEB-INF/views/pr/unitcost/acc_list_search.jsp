<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
    <script>
        alert("로그인 후 이용하세요");
        location.href="${pageContext.request.contextPath}/login.do";
    </script>
</c:if>

<c:forEach var="info" items="${acc_info}">
	<tr ondblclick="sel_send('${info.accessories_id}', '${info.accessories_name}')">
		<td>${info.accessories_id}</td>
		<td>${info.accessories_name}</td>
		<td>${info.accessories_info}</td>
	</tr>
</c:forEach>

<%
	int currentPage = (Integer) request.getAttribute("currentPage");
	int totalPage = (Integer) request.getAttribute("totalPage");
	int pageGroupSize = 10;
	int groupStart = ((currentPage - 1) / pageGroupSize) * pageGroupSize + 1;
	int groupEnd = groupStart + pageGroupSize - 1;
	if (groupEnd > totalPage) groupEnd = totalPage;
%>

<c:if test="${totalPage > 1}">
<tr>
	<td colspan="3" style="text-align:center;">
		<div class="pagination">
			<% if (groupStart > 1) { %>
				<a href="#" onclick="searchAccWithPage(<%= groupStart - 1 %>); return false;">&lt;</a>
			<% } %>

			<% for (int p = groupStart; p <= groupEnd; p++) { %>
				<a href="#" onclick="searchAccWithPage(<%= p %>); return false;"
				   style="margin:0 5px; text-decoration:none; font-weight:<%= (p == currentPage ? "bold" : "normal") %>;">
					<%= p %>
				</a>
			<% } %>

			<% if (groupEnd < totalPage) { %>
				<a href="#" onclick="searchAccWithPage(<%= groupEnd + 1 %>); return false;">&gt;</a>
			<% } %>
		</div>
	</td>
</tr>
</c:if>