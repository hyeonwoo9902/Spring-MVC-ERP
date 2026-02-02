<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>생산계획 수립</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/production/production_plan.css">  
</head>
<body>
  <div class="main">
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>

    <div class="content">

      <!-- 제목바 -->
      <div class="page-titlebar">
        <h2>수주서 목록</h2>
      </div>

      <!-- 수주 테이블 -->
      <table>
        <thead>
          <tr>
            <th>수주번호</th>
            <th>수주일자</th>
            <th>납기일자</th>
            <th>진행상태</th>
            <th>수주구분</th>
            <th>담당자</th>
            <th>거래처</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="order" items="${order_list}">
            <tr ondblclick="location.href='order_detail_for_plan.do?order_id=${order.order_id}'">
              <td>${order.order_id}</td>
              <td>${order.order_day}</td>
              <td>${order.shipment_date}</td>
              <td>${order.order_status}</td>
              <td>${order.order_type}</td>
              <td>${order.user_id}</td>
              <td>${order.business_id}</td>
            </tr>
          </c:forEach>
        </tbody>
      </table>

    </div>
  </div>
</body>
</html>
