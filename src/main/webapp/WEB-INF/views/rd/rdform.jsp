<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <title>연구개발 과제 ${vo != null ? '수정' : '등록'}</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/rdform.css" />
</head>
<body>

	<div class="main">
		<div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
			<div class="content">
				<div id="main_page">
				    <h2>연구개발 과제 ${vo != null ? '수정' : '등록'}</h2>
				    <form method="post" action="${vo != null ? 'update.do' : 'insert.do'}">
				        <table width="100%" cellpadding="6" cellspacing="0">
				            <tr>
				                <td>연구ID</td>
				                <td>
				                    <input type="text" name="researchId"
				                        value="${vo != null ? vo.researchId : newResearchId}"
				                        readonly>
				                </td>
				            </tr>
				            <tr>
				                <td>담당자</td>
				                <td>
				                    <select name="userId" required>
				                        <option value="">선택</option>
				                        <c:forEach var="emp" items="${list1}">
				                            <option value="${emp.user_id}"
				                                <c:if test="${vo != null && vo.userId == emp.user_id}">selected</c:if>
				                            >
				                                ${emp.user_id} (${emp.user_name})
				                            </option>
				                        </c:forEach>
				                    </select>
				                </td>
				            </tr>
				            <tr>
				                <td>모델</td>
				                <td>
				                    <select name="modelId" required>
				                        <option value="">선택</option>
				                        <c:forEach var="modelId" items="${modelIdList}">
				                            <option value="${modelId}"
				                                <c:if test="${vo != null && vo.modelId == modelId}">selected</c:if>
				                            >${modelId}</option>
				                        </c:forEach>
				                    </select>
				                </td>
				            </tr>
				            <tr>
				                <td>유형</td>
				                <td>
				                    <select name="researchType" required>
				                        <option value="">선택</option>
				                        <option value="과제" <c:if test="${vo != null && vo.researchType == '과제'}">selected</c:if>>과제</option>
				                        <option value="시험" <c:if test="${vo != null && vo.researchType == '시험'}">selected</c:if>>시험</option>
				                        <option value="변경요청" <c:if test="${vo != null && vo.researchType == '변경요청'}">selected</c:if>>변경요청</option>
				                    </select>
				                </td>
				            </tr>
				            <tr>
				                <td>제목</td>
				                <td>
				                    <input type="text" name="researchTitle"
				                        value="${vo != null ? vo.researchTitle : ''}" required>
				                </td>
				            </tr>
				            <tr>
				                <td>상세내용</td>
				                <td>
				                    <textarea name="content" rows="4">${vo != null ? vo.content : ''}</textarea>
				                </td>
				            </tr>
				            <tr>
				                <td>상태</td>
				                <td>
				                    <select name="status">
				                        <option value="대기" <c:if test="${vo != null && vo.status == '대기'}">selected</c:if>>대기</option>
				                        <option value="진행중" <c:if test="${vo != null && vo.status == '진행중'}">selected</c:if>>진행중</option>
				                        <option value="완료" <c:if test="${vo != null && vo.status == '완료'}">selected</c:if>>완료</option>
				                    </select>
				                </td>
				            </tr>
				            <tr>
				                <td colspan="2" align="center">
				                    <input type="submit" value="${vo != null ? '수정' : '등록'}">
				                    <input type="button" value="목록" onclick="location.href='rd_list.do'">
				                </td>
				            </tr>
				        </table>
				    </form>
				  </div>
		</div>
	</div>
</body>
</html>
