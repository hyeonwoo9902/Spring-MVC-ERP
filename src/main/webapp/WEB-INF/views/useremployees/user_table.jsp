<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>   
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>		
		
		<c:forEach var="vo" items="${list}">
				<tr>
					<td>${vo.user_id}</td>
					<td>${vo.user_name}</td>
					<td>${vo.department_id}</td>
					<td>${vo.emp_num}</td>
					<%-- <td>${vo.password}</td> --%>
					<td>${vo.email}</td>
					<td>${vo.position}</td>
					<td>${vo.phone_number}</td>
					<td>${vo.tel}</td>
					<td>${vo.pay_step}</td>
					<td>${vo.job}</td>
					<td>
						<fmt:formatDate value="${vo.hire_date}" pattern="yyyy-MM-dd" />
					</td>
				</tr>
			</c:forEach>