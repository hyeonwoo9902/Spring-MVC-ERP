<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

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
    <title>견적/문의 목록</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <style>
        body {
    background: #f5f6fa;
    font-family: 'Pretendard', '맑은 고딕', Arial, sans-serif;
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
}
.content {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 40px 0;
}
.estimate-table-area {
    width: 98%;
    max-width: 1320px;
    margin: 0 auto;
}
.page-titlebar {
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
.page-titlebar h2 {
    margin: 0;
    font-size: 1.18em;
    font-weight: 700;
    letter-spacing: -.5px;
    white-space: nowrap;
}
.batch-btn {
    background: #4a5568;
    color: #fff;
    border: none;
    padding: 10px 35px;
    border-radius: 7px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    box-shadow: 0 2px 8px 0 rgba(70,86,120,0.11);
    transition: background 0.13s, box-shadow 0.15s;
}
.batch-btn:hover {
    background: #232c3d;
    box-shadow: 0 4px 18px 0 rgba(37,99,235,0.14);
}

.estimate-table-card {
    background: #fff;
    border-radius: 0 0 10px 10px;
    box-shadow: 0 3px 22px rgba(36,39,51,0.10);
    padding: 18px 14px 22px 14px;
    box-sizing: border-box;
    width: 100%;
    overflow-x: auto;
}
.estimate-table {
    border-collapse: collapse;
    background: #fff;
    width: 100%;
    min-width: 1200px;
}
.estimate-table th, .estimate-table td {
    border: 1px solid #e3e7ef;
    padding: 10px 10px;
    font-size: 15px;
    text-align: center;
    white-space: nowrap;
}
.estimate-table th {
    background: #f1f1f1;
    font-weight: bold;
    color: #353f54;
}
.estimate-table tbody tr {
    background: #fff;
    transition: background 0.12s;
}
.estimate-table tbody tr:hover {
    background: #eaf1fa;
}
input[type="checkbox"] {
    accent-color: #4a5568;
    width: 17px;
    height: 17px;
}
.download-link {
    color: #226be2;
    text-decoration: underline;
    font-size: 14px;
    font-weight: 500;
    transition: color 0.18s;
}
.download-link:hover {
    color: #1746b3;
}
@media (max-width: 1300px) {
    .estimate-table-area, .estimate-table-card, .page-titlebar { max-width: 99vw; }
    .estimate-table { min-width: 900px;}
}
@media (max-width: 900px) {
    .page-titlebar, .estimate-table-card, .estimate-table-area { padding: 8px 1vw 8px 1vw;}
    .estimate-table th, .estimate-table td { font-size: 13px; padding: 7px 2px;}
    .batch-btn { font-size: 13px; padding: 7px 10px;}
}
@media (max-width: 700px) {
    .content { padding: 8px 1vw 18px 1vw;}
    .estimate-table-area, .page-titlebar, .estimate-table-card { padding: 4px 1vw 6px 1vw; }
    .estimate-table th, .estimate-table td { font-size: 12px; padding: 6px 2px;}
}
    </style>
    <script>
        function submitReplyComplete() {
            var checked = document.querySelectorAll('input[name="estimate_ids"]:checked');
            if (checked.length === 0) {
                alert('처리할 견적을 선택하세요.');
                return;
            }
            if (confirm('선택한 견적을 답변완료 처리 하시겠습니까?')) {
                document.getElementById('batchReplyForm').submit();
            }
        }
        function toggleAll(master) {
            var boxes = document.getElementsByName('estimate_ids');
            for (var i = 0; i < boxes.length; i++) boxes[i].checked = master.checked;
        }
    </script>
</head>
<body>
    <div class="main">
        <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
        <div class="content">
            <div class="estimate-table-area">
                <div class="page-titlebar">
                    <h2>견적/문의 접수 목록</h2>
                    <button type="button" class="batch-btn" onclick="submitReplyComplete()">완료</button>
                </div>
                <div class="estimate-table-card">
                    <form id="batchReplyForm" method="post" action="${pageContext.request.contextPath}/estimatewriter/batchReplyComplete.do">
                        <table class="estimate-table">
                            <thead>
                                <tr>
                                    <th><input type="checkbox" onclick="toggleAll(this)"/></th>
                                    <th>견적ID</th>
                                    <th>제목</th>
                                    <th>견적요청/문의</th>
                                    <th>회사명</th>
                                    <th>담당자</th>
                                    <th>연락처</th>
                                    <th>이메일</th>
                                    <th>부서</th>
                                    <th>직책</th>
                                    <th>접수일자</th>
                                    <th>첨부파일</th>
                                    <th>상태</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="vo" items="${list}">
                                    <tr>
                                        <td>
                                            <input type="checkbox" name="estimate_ids" value="${vo.estimate_id}"/>
                                        </td>
                                        <td>${vo.estimate_id}</td>
                                        <td>${vo.title}</td>
                                        <td>${vo.estimate}</td>
                                        <td>${vo.company_name}</td>
                                        <td>${vo.estw_manger}</td>
                                        <td>${vo.estw_tel}</td>
                                        <td>${vo.estw_email}</td>
                                        <td>${vo.estw_dept}</td>
                                        <td>${vo.estw_position}</td>
                                        <td>
                                            <fmt:formatDate value="${vo.reg_date}" pattern="yyyy-MM-dd"/>
                                        </td>
                                        <td>
                                            <c:if test="${not empty vo.file_path}">
                                                <a href="${pageContext.request.contextPath}/download/estimatewriter/${fn:substringAfter(vo.file_path, '/upload/estimatewriter/')}"
                                                   class="download-link" target="_blank">다운로드</a>
                                            </c:if>
                                        </td>
                                        <!-- ★★★★★↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓
                                             상태 출력 부분 반드시 아래처럼 수정해야 DB값에 따라 동작합니다.
                                        -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${vo.status eq '완료'}">답변완료</c:when>
                                                <c:otherwise>대기</c:otherwise>
                                            </c:choose>
                                        </td>
                                      
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </form>
                </div>
            </div>
        </div>    
    </div>
</body>
</html>
