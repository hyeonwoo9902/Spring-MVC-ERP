<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>생산 계획 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<style>
body {
    background: #f5f6fa;
    font-family: 'Pretendard', 'Apple SD Gothic Neo', Arial, sans-serif;
    margin: 0;
    min-height: 100vh;
}
.main {
    display: flex;
    min-height: 100vh;
}
.sidebar {
    min-width: 220px;
    background: #232c3d;
    display: block;
}
.content {
    flex: 1;
    padding: 40px 40px 40px 40px;
}
.page-titlebar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #4a5568;
    color: #fff;
    padding: 12px 20px;
    border-radius: 4px 4px 0 0;
    margin-bottom: 20px;
}
.page-titlebar h2 {
    color: #fff;
    font-size: 22px;
    font-weight: 700;
    margin: 0;
    letter-spacing: -1px;
}
.plan-table {
    border-collapse: collapse;
    width: 100%;
    min-width: 900px;
    background: #fff;
    border-radius: 0 0 8px 8px;
    overflow: hidden;
    box-shadow: 0 3px 16px rgba(44,62,80,0.06);
}
.plan-table th, .plan-table td {
    border: 1px solid #e4e7ee;
    padding: 11px 12px;
    font-size: 15px;
    text-align: center;
    white-space: nowrap;
}
.plan-table thead th {
    background: #f1f1f1;
    color: #4a5568;
    font-weight: 700;
    font-size: 15px;
}
.plan-table tr {
    background: #fff;
    transition: background 0.13s;
}
.plan-table tbody tr:hover {
    background: #e3e9f6;
}
.plan-table td form {
    display: inline-block;
    margin: 0;
}
.plan-btn {
    padding: 7px 17px;
    font-size: 14px;
    border-radius: 6px;
    background: #4a5568;
    color: #fff;
    border: none;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.16s;
    margin: 0 2px;
}
.plan-btn.complete {
    background: #28a745;
    color: #fff;
}
.plan-btn:hover {
    background: #232c3d;
}
.plan-btn.complete:hover {
    background: #218838;
}
@media (max-width:900px) {
    .plan-table { min-width: 640px; font-size: 12px;}
    .content { padding: 14px; }
    .page-titlebar { padding: 10px 10px; }
    .plan-btn { font-size: 12px; padding: 6px 8px; }
}
</style>
</head>
<body>
    <div class="main">
        <div class="sidebar">
            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp"%>
        </div>
        <div class="content">
            <div class="page-titlebar">
                <h2>생산계획 목록</h2>
            </div>
            <table class="plan-table">
                <thead>
                    <tr>
                        <th>계획ID</th>
                        <th>수주ID</th>
                        <th>모델ID</th>
                        <th>계획일</th>
                        <th>계획수량</th>
                        <th>담당자</th>
                        <th>비고</th>
                        <th>생산시작</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="plan" items="${planList}">
                        <tr>
                            <td>${plan.plan_id}</td>
                            <td>${plan.order_id}</td>
                            <td>${plan.model_id}</td>
                            <td>${plan.plan_date}</td>
                            <td>${plan.plan_ea}</td>
                            <td>${plan.user_id}</td>
                            <td>${plan.remark}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${!plan.produced}">
                                        <form action="production_start_form.do" method="get">
                                            <input type="hidden" name="plan_id" value="${plan.plan_id}" />
                                            <button type="submit" class="plan-btn">생산하기</button>
                                        </form>
                                    </c:when>
                                    <c:when test="${plan.produced and plan.quality_status ne '완료'}">
                                        <form action="production_update_form.do" method="get">
                                            <input type="hidden" name="plan_id" value="${plan.plan_id}" />
                                            <button type="submit" class="plan-btn">수정</button>
                                        </form>
                                    </c:when>
                                    <c:when test="${plan.produced and plan.quality_status eq '완료' and not plan.allProductionComplete}">
										<form action="complete_production.do" method="post">
											<input type="hidden" name="plan_id" value="${plan.plan_id}" />
											<button type="submit" style="background-color: #28a745; color: white;">생산완료</button>
										</form>
									</c:when>

									<c:when test="${plan.allProductionComplete}">
										<span style="color: gray;">생산완료됨</span>
									</c:when>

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
