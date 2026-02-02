<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>품질검사 상세보기</title>
	<link rel="stylesheet" href="/erp/resources/css/production/quality_detail.css">
</head>
<body>
<div class="main">
    <div class="sidebar">
        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
        <div class="content-header">
            <span>🔍</span>
            <span>검사 상세 정보</span>
        </div>

        <div class="section-title">검사 마스터</div>
        <table class="excel-style">
            <thead>
                <tr><th colspan="2">검사 마스터</th></tr>
            </thead>
            <tbody>
                <tr><th>검사 ID</th><td>${test.test_id}</td></tr>
                <tr><th>생산 ID</th><td>${test.production_id}</td></tr>
                <tr><th>검사일자</th><td>${test.test_date}</td></tr>
                <tr><th>최종결과</th><td>${test.final_result}</td></tr>
                <tr><th>비고</th><td>${test.test_remark}</td></tr>
            </tbody>
        </table>

        <form action="update_test_result.do" method="post" style="margin-top:20px;">
            <input type="hidden" name="test_id" value="${test.test_id}" />

            <div class="section-title">검사 상세</div>
            <table class="excel-style">
                <thead>
                    <tr>
                        <th>항목 ID</th>
                        <th>검사항목</th>
                        <th>결과</th>
                        <th>수량</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="d" items="${details}">
                        <tr>
                            <td>
                                ${d.test_detail_id}
                                <input type="hidden" name="test_detail_idList" value="${d.test_detail_id}" />
                            </td>
                            <td>${d.test_item_name}</td>
                            <td>
                                <select name="test_resultList">
                                    <option value="대기" ${d.test_result eq '대기' ? 'selected' : ''}>대기</option>
                                    <option value="PASS" ${d.test_result eq 'PASS' ? 'selected' : ''}>PASS</option>
                                    <option value="FALL" ${d.test_result eq 'FALL' ? 'selected' : ''}>FALL</option>
                                </select>
                            </td>
                            <td>
                                <input type="number" name="test_eaList" value="${d.test_ea}" min="0" />
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div style="margin-top:16px;">
                <button type="submit">검사결과 저장</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
