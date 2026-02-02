<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>생산계획 등록</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <style>
        .content { padding: 40px; }
        .form-wrapper {
            width: 600px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #ddd;
            background-color: #f9f9f9;
        }
        .form-wrapper h2 {
            margin-bottom: 20px;
            font-size: 20px;
            color: #232323;
        }
        .form-row {
            margin-bottom: 15px;
        }
        .form-row label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
        .form-row input, .form-row textarea {
            width: 300px;
            padding: 5px;
        }
        .form-row input[readonly] {
            background-color: #eee;
        }
        .form-row textarea {
            resize: vertical;
        }
        .form-btn {
            text-align: center;
        }
        .form-btn button {
            padding: 8px 20px;
            background-color: #3f91d5;
            color: white;
            border: none;
            cursor: pointer;
        }
        .form-btn button:hover {
            background-color: #357bb7;
        }
    </style>
</head>
<body>
    <div class="main">
        <!-- 사이드바 -->
        <div class="sidebar">
            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
        </div>

        <!-- 본문 -->
        <div class="content">
            <div class="form-wrapper">
                <h2>생산계획 등록</h2>
                <form method="post" action="plan_insert.do">
                    <div class="form-row">
                        <label>수주번호</label>
                        <input type="text" name="order_id" value="${order_id}" readonly required />
                    </div>
                    <div class="form-row">
                        <label>모델 ID</label>
                        <input type="text" name="model_id" value="${model_id}" readonly required />
                    </div>
                    <div class="form-row">
                        <label>수주수량</label>
                        <input type="number" value="${order_ea}" readonly />
                    </div>
                    <div class="form-row">
                        <label>계획수량</label>
                        <input type="number" name="plan_ea" min="1" required />
                    </div>
                    <div class="form-row">
                        <label>계획일자</label>
                        <input type="date" name="plan_date" required />
                    </div>
                    <div class="form-row">
                        <label>담당자 ID</label>
                        <input type="text" name="user_id" required />
                    </div>
                    <div class="form-row">
                        <label>비고</label>
                        <textarea name="remark" rows="3" placeholder="특이사항 등..."></textarea>
                    </div>
                    <div class="form-btn">
                        <button type="submit">계획 등록</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
