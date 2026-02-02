<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%
    String mode = request.getAttribute("mode") == null ? "add" : (String)request.getAttribute("mode");
%>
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
    <title>RMA ${mode == "add" ? "신규접수" : "수정"}</title>
    <link rel="stylesheet" href="/erp/resources/css/rmaform.css" />
</head>
<body>
    <h2 align="center">RMA ${mode == "add" ? "신규접수" : "수정"}</h2>
    <form action="${mode == 'add' ? 'rmaAdd.do' : 'rmaEdit.do'}" method="post" enctype="multipart/form-data" align="center">
        <c:if test="${mode == 'edit'}">
            <input type="hidden" name="rma_id" value="${vo.rma_id}">
            <input type="hidden" name="image_path" value="${vo.image_path}">
        </c:if>

        담당자ID:
        <select name="user_id" required>
            <c:forEach var="u" items="${list1}">
                <option value="${u.user_id}" <c:if test="${vo != null && u.user_id eq vo.user_id}">selected</c:if>>
                    ${u.user_id} (${u.user_name})
                </option>
            </c:forEach>
        </select><br><br>

        품목명:
        <select name="order_id" required>
            <c:forEach var="order" items="${list2}">
                <option value="${order}" <c:if test="${vo != null && order eq vo.order_id}">selected</c:if>>
                    ${order}
                </option>
            </c:forEach>
        </select><br><br>

        고객명: <input type="text" name="customer_name" value="${mode == 'edit' ? vo.customer_name : ''}" required><br>
        고객번호: <input type="text" name="customer_phone" value="${mode == 'edit' ? vo.customer_phone : ''}" required><br>
        고객메일: <input type="email" name="customer_email" value="${mode == 'edit' ? vo.customer_email : ''}"><br>
        RMA상태: <input type="text" name="rma_type" value="${mode == 'edit' ? vo.rma_type : ''}" required><br>
        원인: <input type="text" name="issue" value="${mode == 'edit' ? vo.issue : ''}" required><br>

        진행상태:
        <select name="status" required>
            <option value="접수" <c:if test="${mode == 'edit' && vo.status eq '접수'}">selected</c:if>>접수</option>
            <option value="수리중" <c:if test="${mode == 'edit' && vo.status eq '수리중'}">selected</c:if>>수리중</option>
            <option value="수리완료" <c:if test="${mode == 'edit' && vo.status eq '수리완료'}">selected</c:if>>수리완료</option>
            <option value="폐기" <c:if test="${mode == 'edit' && vo.status eq '폐기'}">selected</c:if>>폐기</option>
        </select><br>

        비고: <input type="text" name="remark" value="${mode == 'edit' ? vo.remark : ''}"><br>

        <!-- 첨부파일 미리보기/다운로드 영역 START -->
        <c:if test="${mode == 'edit' && vo.image_path != null && vo.image_path != ''}">
            <div style="margin:15px 0; text-align:left;">
                <b>첨부파일:</b><br>
                <img src="showImage.do?fileName=${vo.image_path}" width="120" style="border:1px solid #aaa;"><br>
                <a href="showImage.do?fileName=${vo.image_path}" target="_blank">
                    ${vo.image_path}
                </a>
            </div>
        </c:if>

        첨부파일: <input type="file" name="image_file"><br><br>
        <!-- 첨부파일 미리보기/다운로드 영역 END -->

        <button type="submit">${mode == "add" ? "저장" : "수정"}</button>
        <button type="button" onclick="history.back()">취소</button>
    </form>
</body>
</html>
