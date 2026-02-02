<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
    <title>방문지원신청서 목록</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
    
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background-color: #f5f6fa;
            color: #232323;
            margin: 0;
            min-height: 100vh;
        }
        button {
            background: none;
            border: none;
            padding: 0;
            margin: 0 6px;
            font-size: 16px;
            cursor: pointer;
            color: inherit;
        }
        /* 완료 버튼 스타일 분리 (타이틀바용) */
        .vis-complete-btn {
            background: #4a5568;
            color: #fff;
            border: none;
            border-radius: 7px;
            padding: 9px 26px 9px 22px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 7px;
            transition: background 0.13s, box-shadow 0.15s;
        }

        .main {
            display: flex;
            min-height: 100vh;
        }
        .sidebar {
            min-width: 220px;
            background: #232c3d;
        }
        .content {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 40px 0;
        }
        .vis-table-area {
            width: 98%;
            max-width: 1320px;
            margin: 0 auto;
        }
        .vis-titlebar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #4a5568;
            color: #fff;
            padding: 18px 40px;
            border-radius: 10px 10px 0 0;
            width: 100%;
            box-sizing: border-box;
        }
        .vis-titlebar h2 {
            margin: 0;
            font-size: 1.18em;
            font-weight: 700;
            letter-spacing: -.5px;
            white-space: nowrap;
        }
        .vis-table-card {
            background: #fff;
            border-radius: 0 0 10px 10px;
            box-shadow: 0 3px 22px rgba(36,39,51,0.10);
            padding: 18px 14px 22px 14px;
            box-sizing: border-box;
            width: 100%;
            overflow-x: auto;
        }
        .vis-table {
            border-collapse: collapse;
            background: #fff;
            width: 100%;
            min-width: 1200px;
        }
        .vis-table th, .vis-table td {
            border: 1px solid #e3e7ef;
            padding: 10px 10px;
            font-size: 15px;
            text-align: center;
            white-space: nowrap;
        }
        .vis-table th {
            background: #f1f1f1;
            font-weight: bold;
            color: #353f54;
        }
        .vis-table tbody tr {
            background: #fff;
            transition: background 0.12s;
        }
        .vis-table tbody tr:hover {
            background: #eaf1fa;
        }
        input[type="checkbox"] {
            accent-color: #4a5568;
            width: 17px;
            height: 17px;
        }
        @media (max-width: 1300px) {
            .vis-table-area, .vis-table-card, .vis-titlebar { max-width: 99vw; }
            .vis-table { min-width: 900px;}
        }
        @media (max-width: 900px) {
            .vis-titlebar, .vis-table-card, .vis-table-area { padding: 8px 1vw 8px 1vw;}
            .vis-table th, .vis-table td { font-size: 13px; padding: 7px 2px;}
        }
        @media (max-width: 700px) {
            .content { padding: 8px 1vw 18px 1vw;}
            .vis-table-area, .vis-titlebar, .vis-table-card { padding: 4px 1vw 6px 1vw; }
            .vis-table th, .vis-table td { font-size: 12px; padding: 6px 2px;}
        }
    </style>
    <script>
        function toggleAll(source) {
            const checkboxes = document.querySelectorAll('input[name="formIds"]:not(:disabled)');
            checkboxes.forEach(cb => cb.checked = source.checked);
        }
        function submitVisitComplete() {
            // 완료 버튼을 타이틀바에 올렸으므로 form submit을 JS로 트리거
            if (confirm('선택한 신청서를 방문완료 처리하시겠습니까?')) {
                document.getElementById('visitCompleteForm').submit();
            }
        }
    </script>
</head>
<body>
    <div class="main">
        <div class="sidebar">
		    <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
		</div>
        <div class="content">
            <div class="vis-table-area">
                <!-- 완료버튼을 타이틀바 우측에 배치 -->
                <div class="vis-titlebar">
                    <h2>방문지원신청서 목록</h2>
                    <button type="button" class="vis-complete-btn" onclick="submitVisitComplete()">
                        <i class="fi fi-rr-add-document"></i>
                        방문완료
                    </button>
                </div>
                <div class="vis-table-card">
                    <!-- 폼의 ID를 추가하여 JS에서 submit 제어 -->
                    <form id="visitCompleteForm" method="post" action="${pageContext.request.contextPath}/visitComplete.do">
                        <table class="vis-table">
                            <thead>
                                <tr>
                                    <th>
                                        <input type="checkbox" onclick="toggleAll(this)" />
                                        신청서 ID
                                    </th>
                                    <th>회사명</th>
                                    <th>회사주소</th>
                                    <th>담당부서</th>
                                    <th>담당자</th>
                                    <th>연락처</th>
                                    <th>특이사항</th>
                                    <th>등록일</th>
                                    <th>상태</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="vo" items="${list}">
                                    <tr>
                                        <td>
                                            <c:choose>
                                                <c:when test="${vo.visit_status ne '완료'}">
                                                    <input type="checkbox" name="formIds" value="${vo.form_id}" />
                                                </c:when>
                                                <c:otherwise>
                                                    <input type="checkbox" disabled />
                                                </c:otherwise>
                                            </c:choose>
                                            ${vo.form_id}
                                        </td>
                                        <td>${vo.company_name}</td>
                                        <td>${vo.company_addr}</td>
                                        <td>${vo.dept_name}</td>
                                        <td>${vo.manager_name}</td>
                                        <td>${vo.manager_phone}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${fn:length(vo.remark) > 20}">
                                                    <c:out value="${fn:substring(vo.remark, 0, 20)}..." />
                                                </c:when>
                                                <c:otherwise>
                                                    ${vo.remark}
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty vo.reg_date}">
                                                    <fmt:formatDate value="${vo.reg_date}" pattern="yyyy-MM-dd" />
                                                </c:when>
                                                <c:otherwise>
                                                    -
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${empty vo.visit_status}">
                                                    대기
                                                </c:when>
                                                <c:otherwise>
                                                    ${vo.visit_status}
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty list}">
                                    <tr>
                                        <td colspan="9">등록된 신청서가 없습니다.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
