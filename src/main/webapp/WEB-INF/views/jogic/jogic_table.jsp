<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

 		<c:forEach var="vo" items="${list}">
	      <tr>
	        <td>${vo.emp_num}</td>
	        <td>${vo.user_name}</td>
	        <td>${vo.department_id}</td>
	        <td>${vo.position}</td>
	        <td>${vo.tel}</td>
	        <td>${vo.email}</td>
	        <td>
	          <form action="jogic_form.do" method="get" style="display:inline;">
	            <input type="hidden" name="emp_num" value="${vo.emp_num}">
	            <input type="submit" value="수정" class="link-btn">
	          </form>
	          <form action="jogic_delete.do" method="post"
	                onsubmit="return confirm('정말 삭제하시겠습니까?')" style="display:inline;">
	            <input type="hidden" name="emp_num" value="${vo.emp_num}">
	            <input type="submit" value="삭제" class="link-btn">
	          </form>
	        </td>
	      </tr>
	    </c:forEach>