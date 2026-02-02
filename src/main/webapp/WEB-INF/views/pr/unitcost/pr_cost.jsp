<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${ empty sessionScope.loginUser }">
    <script>
        alert("로그인 후 이용하세요");
        location.href="${pageContext.request.contextPath}/login.do";
    </script>
</c:if>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>구매단가등록</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/pr/pr_cost.css" />
    <script src="/erp/resources/js/httpRequest.js"></script>
    <script src="/erp/resources/js/prCost.js"></script>
    <style>
        .tab-header { display: flex; border-bottom: 2px solid #ddd; margin-bottom: 10px; }
        .tab-btn {
            padding: 10px 20px; border: none; background: #f1f1f1;
            cursor: pointer; font-weight: bold;
        }
        .tab-btn.active { background: #007bff; color: #fff; }
        .tab-content { display:none; }
        .tab-content.active { display:block; }
        .table-wrap { border: 1px solid #ccc; }
        .table-header, .table-body { border-collapse: collapse; table-layout: fixed; width: 100%; }
        .table-header th, .table-body td {
            border: 1px solid #ccc; padding: 4px; text-align: center;
        }
        input[type="text"] { width: 95%; border: none; outline: none; }
    </style>
</head>
<body>
<div class="main">
    <div class="sidebar">
        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
        <div class="page-titlebar">
        <h2>구매단가등록</h2>
        </div>
        <form id="searchForm" onsubmit="return false;">
            <div class="search-condition">
                <div class="row">
                    <label>적용기준일</label>
                    <input type="date" name="from_date"> ~ <input type="date" name="to_date">
                    <label>구매거래처</label>
                    <input type="text" name="business_id">
                    <label>내외자구분</label>
                    <select name="procurement">
                        <option value="">전체</option>
                        <option value="내수">내수</option>
                        <option value="수출">수출</option>
                    </select>
                </div>
                <div class="row">
                    <label>구매담당자</label>
                    <input type="text" name="user_name">
                    <label>품명</label>
                    <input type="text" name="model_name">
                    <label>품번</label>
                    <input type="text" name="model_id">
                    <label>단위</label>
                    <input type="text" name="unit">
                    <label><input type="checkbox" name="latest_only" checked> 최종단가만조회</label>
                    <input type="button" value="조회" onclick="searchCost(this.form)">
                </div>
            </div>
        </form>

        <!-- 탭 버튼 -->
        <div class="tab-header">
            <button id="tab-btn-model" class="tab-btn active" onclick="showTab('model')">📦 모델</button>
            <button id="tab-btn-acc" class="tab-btn" onclick="showTab('acc')">🛠️ 악세사리</button>
        </div>

        <!-- ====================== 모델 ====================== -->
        <div id="tab-model" class="tab-content active">
            <div class="button-group">
                <input type="button" onclick="addRow()" value="+">
                <input type="button" onclick="updateDB()" value="반영">
                <input type="button" onclick="checkSelect()" value="삭제">
            </div>
            <div class="table-wrap">
                <table class="table-header">
                   <colgroup>
                    <col style="width:3%;">
                    <col style="width:8%;">
                    <col style="width:22%;">
                    <col style="width:7%;">
                    <col style="width:8%;">
                    <col style="width:8%;">
                    <col style="width:8%;">
                    <col style="width:13%;">
                    <col style="width:10%;">
                    <col style="width:13%;">
                </colgroup>
                    <thead>
                        <tr>
                            <th>삭제</th><th>품번</th><th>품명</th><th>거래처</th><th>단위</th>
                            <th>내외자</th><th>통화</th><th>단가</th><th>적용일자</th><th>최종작업자</th>
                        </tr>
                    </thead>
                </table>
                <div class="scroll-body">
                    <form id="updateForm">
                        <table id="cost_view" class="table-body">
                           <colgroup>
                          <col style="width:3%;">
                          <col style="width:8%;">
                          <col style="width:22%;">
                          <col style="width:7%;">
                          <col style="width:8%;">
                          <col style="width:8%;">
                          <col style="width:8%;">
                          <col style="width:13%;">
                          <col style="width:10%;">
                          <col style="width:13%;">
                      </colgroup>
                            <jsp:include page="pr_cost_list.jsp"/>
                        </table>
                    </form>
                    <form id="insertForm">
                        <table id="cost_new" class="table-body">
                            <colgroup>
                          <col style="width:3%;">
                          <col style="width:8%;">
                          <col style="width:22%;">
                          <col style="width:7%;">
                          <col style="width:8%;">
                          <col style="width:8%;">
                          <col style="width:8%;">
                          <col style="width:13%;">
                          <col style="width:10%;">
                          <col style="width:13%;">
                      </colgroup>
                            <tbody><!-- addRow()로 행이 추가됨 --></tbody>
                        </table>
                    </form>
                </div>
            </div>
        </div>

        <!-- ====================== 악세사리 ====================== -->
        <div id="tab-acc" class="tab-content">
            <div class="button-group">
                <input type="button" onclick="addAccRow()" value="+">
                <input type="button" onclick="updateAccDB()" value="반영">
                <input type="button" onclick="checkAccSelect()" value="삭제">
            </div>
            <div class="table-wrap">
                <table class="table-header">
                    <colgroup>
                        <col style="width:3%;"><col style="width:8%;"><col style="width:22%;"><col style="width:7%;">
                        <col style="width:8%;"><col style="width:8%;"><col style="width:8%;"><col style="width:13%;">
                        <col style="width:10%;"><col style="width:13%;">
                    </colgroup>
                    <thead>
                        <tr>
                            <th>삭제</th><th>악세사리코드</th><th>악세사리명</th><th>거래처</th><th>단위</th>
                            <th>내외자</th><th>통화</th><th>단가</th><th>적용일자</th><th>최종작업자</th>
                        </tr>
                    </thead>
                </table>
                <div class="scroll-body">
                    <form id="updateAccForm">
                        <table id="acc_view" class="table-body">
                            <jsp:include page="pr_acc_list.jsp"/>
                        </table>
                    </form>
                    <form id="insertAccForm">
                        <table id="acc_new" class="table-body">
                            <colgroup>
                                <col style="width:3%;"><col style="width:8%;"><col style="width:22%;"><col style="width:7%;">
                                <col style="width:8%;"><col style="width:8%;"><col style="width:8%;"><col style="width:13%;">
                                <col style="width:10%;"><col style="width:13%;">
                            </colgroup>
                            <tbody><!-- addAccRow()로 행이 추가됨 --></tbody>
                        </table>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function showTab(tabName) {
        document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
        document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
        document.getElementById('tab-btn-' + tabName).classList.add('active');
        document.getElementById('tab-' + tabName).classList.add('active');
    }
</script>
</body>
</html>
