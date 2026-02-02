<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>생산 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<style>
    .content h2 {
        margin-bottom: 16px;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 16px;
    }
    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }
    tr:hover {
        background-color: #f3f7fc;
        cursor: pointer;
    }
</style>
</head>
<body>
    <div class="main">
        <div class="sidebar">
            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
        </div>
        <div class="content">
            <h2>생산 목록</h2>

            <table>
                <thead>
                    <tr>
                        <th>생산 ID</th>
                        <th>모델명</th>
                        <th>생산일자</th>
                        <th>생산수량</th>
                        <th>상태</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="prod" items="${productionList}">
                        <tr ondblclick="location.href='quality_edit.do?production_id=${prod.production_id}'">
                            <td>${prod.production_id}</td>
                            <td>${prod.model_id}</td>
                            <td>${prod.production_date}</td>
                            <td>${prod.production_ea}</td>
                            <td>${prod.status}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
