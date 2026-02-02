<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        
        <title>Technical Support List</title>
         <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    	<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
        <style>
            table { border-collapse: collapse; width: 100%; }
            th, td { border: 1px solid #ccc; padding: 8px; text-align: center; }
            th { background: #f5f5f5; }
        </style>
    </head>
    <body>
    <jsp:include page="../sidebar/sidebar.jsp"/>
        <h2>Technical Support List</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Content</th>
                    <th>Email</th>
                    <th>Model ID</th>
                    <th>Product Code</th>
                    <th>Symptom Info</th>
                    <th>Reg Date</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty list}">
                        <tr>
                            <td colspan="9">등록된 데이터가 없습니다.</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="vo" items="${list}">
                            <tr>
                                <td>${vo.technical_id}</td>
                                <td>${vo.technical_name}</td>
                                <td>${vo.technical_address}</td>
                                <td>${vo.technical_content}</td>
                                <td>${vo.technical_email}</td>
                                <td>${vo.model_id}</td>
                                <td>${vo.product_code}</td>
                                <td>${vo.symptom_info}</td>
                                <td>
                                    <fmt:formatDate value="${vo.reg_date}" pattern="yyyy-MM-dd"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    
    </body>
</html>
