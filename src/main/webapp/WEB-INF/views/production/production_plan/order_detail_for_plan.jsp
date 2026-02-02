<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>생산계획 상세</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
	<link rel="stylesheet" href="/erp/resources/css/production/order_detail_for.css"/>
</head>
	<body>
	    <div class="main">
	        <div class="sidebar">
	            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
	        </div>
	        <div class="content">
	
	            <!-- 제목바 -->
	            <div class="page-titlebar">
	                <h2>수주 상세 목록</h2>
	                <div class="right-link">
	                    <a href="production_plan.do">수주 목록</a>
	                </div>
	            </div>
	
	            <!-- 테이블 -->
	            <table>
	                <thead>
	                    <tr>
	                        <th>상세번호</th>
	                        <th>모델ID</th>
	                        <th>단위</th>
	                        <th>단가</th>
	                        <th>수량</th>
	                        <th>계획수립</th>
	                    </tr>
	                </thead>
	                <tbody>
	                    <c:forEach var="detail" items="${order_detail_list}">
	                        <tr>
	                            <td>${detail.detail_id}</td>
	                            <td>${detail.model_id}</td>
	                            <td>${detail.unit}</td>
	                            <td>${detail.cost}</td>
	                            <td>${detail.order_ea}</td>
	                            <td>
	                                <c:choose>
	                                    <c:when test="${not fn:contains(planned_model_ids, detail.model_id)}">
	                                        <form method="get" action="plan_form.do">
	                                            <input type="hidden" name="order_id" value="${detail.order_id}" />
	                                            <input type="hidden" name="model_id" value="${detail.model_id}" />
	                                            <input type="hidden" name="order_ea" value="${detail.order_ea}" />
	                                            <button type="submit" class="plan-btn">계획수립</button>
	                                        </form>
	                                    </c:when>
	                                    <c:otherwise>
	                                        <span style="color:gray;">수립완료</span>
	                                    </c:otherwise>
	                                </c:choose>
	                            </td>
	                        </tr>
	                    </c:forEach>
	                </tbody>
	            </table>
	
	        </div>
	    </div>
	</body>
</html>
