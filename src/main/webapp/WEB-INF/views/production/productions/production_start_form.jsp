<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>생산 시작 입력</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <style>
        .content {
            padding: 30px;
        }

        /* FLEX 컨테이너 */
        .flex-container {
            display: flex;
            justify-content: space-between;
            gap: 20px;
        }

        /* 공통 박스 스타일 */
        .form-box {
            flex: 1;
            border: 1px solid #ccc;
            padding: 24px;
            background-color: #f9f9f9;
            box-sizing: border-box;
        }

        .form-box h2 {
            margin-bottom: 20px;
            font-size: 20px;
        }

        .form-box label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        .form-box input[type="text"],
        .form-box input[type="number"],
        .form-box input[type="date"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            box-sizing: border-box;
        }

        .form-box textarea {
            width: 100%;
            height: 80px;
            margin-top: 5px;
            box-sizing: border-box;
        }

        .form-box button {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }

        .form-box button:hover {
            background-color: #0056b3;
        }

        .acc-table {
            width: 100%;
            border-collapse: collapse;
        }

        .acc-table th, .acc-table td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: center;
        }

        .acc-table th {
            background-color: #e9ecef;
        }
    </style>
</head>
<body>
    <div class="main">
        <div class="sidebar">
            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
        </div>
        <div class="content">
            <div class="flex-container">
                <!-- 생산 시작 입력 폼 -->
                <div class="form-box">
                    <h2>생산 시작 정보 입력</h2>
                    <form method="post" action="production_insert.do">
                        <label>계획 ID</label>
                        <input type="text" name="plan_id" value="${plan.plan_id}" readonly />

                        <label>수주서 ID</label>
                        <input type="text" name="order_id" value="${plan.order_id}" readonly />

                        <label>모델 ID</label>
                        <input type="text" name="model_id" value="${plan.model_id}" readonly />

                        <label>계획 수량</label>
                        <input type="text" value="${plan.plan_ea}" readonly />

                        <label>생산 수량</label>
                        <input type="number" name="production_ea" required />

                        <label>생산일</label>
                        <input type="date" name="production_date" required />

                        <label>생산 담당자</label>
                        <input type="text" name="user_id" value="${sessionScope.loginUser.user_id}" readonly />

                        <label>비고</label>
                        <textarea name="remark"></textarea>

                        <button type="submit">생산 시작</button>
                    </form>
                </div>

                <!-- 악세사리 재고 정보 테이블 -->
                <div class="form-box">
                    <h2>🔧 사용 악세사리 및 재고 정보</h2>
                    <table class="acc-table">
                        <thead>
                            <tr>
                                <th>악세사리 ID</th>
                                <th>악세사리명</th>
                                <th>설명</th>
                                <th>재고</th>
                                <th>단위</th>
                                <th>안전재고</th>
                                <th>발주필요수량</th>
                                <th>최종수정일</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="acc" items="${accessories}">
                                <tr>
                                    <td>${acc.accessories}</td>
                                    <td>${acc.accessories_name}</td>
                                    <td>${acc.accessories_info}</td>
                                    <td>${acc.acc_amount}</td>
                                    <td>${acc.unit}</td>
                                    <td>${acc.acc_safety_amount}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${acc.acc_tiq_amount != null}">
                                                ${acc.acc_tiq_amount}
                                            </c:when>
                                            <c:otherwise>0</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${acc.update_date}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
