<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<tbody id="material_tbody">
<c:forEach var="vo" items="${material_list}">
	<tr>
		<td>${vo.material_type}</td>
		<td>${vo.material_id}</td>
		<td>${vo.material_name}</td>
		<td>${vo.unit}</td>
		<td>${vo.current_qty}</td>
		<td>${vo.incoming_po_qty}</td>
		<td>${vo.incoming_pr_qty}</td>
		<td>${vo.outgoing_qty}</td>
		<td>${vo.safety_qty}</td>
	</tr>
</c:forEach>
</tbody>

<div class="pagination" style="text-align:center; margin-top:10px;">
  <c:forEach var="i" begin="1" end="${totalPages}">
    <a href="material_status.do?page=${i}&size=10"
       style="margin:2px; padding:4px 8px; background:${i == currentPage ? '#4a5568' : '#e2e8f0'}; color:${i == currentPage ? '#fff' : '#000'}; text-decoration:none; border-radius:4px;">
       ${i}
    </a>
  </c:forEach>
</div>
