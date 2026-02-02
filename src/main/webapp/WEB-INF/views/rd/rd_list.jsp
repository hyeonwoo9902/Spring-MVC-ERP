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
  <meta charset="UTF-8">
  <title>연구개발 과제 목록</title>

  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
   <link rel="stylesheet" href="/erp/resources/css/rma/rd.css" />
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">


  <script>
    function showContent(content, title) {
      if (!content) content = '상세 내용이 없습니다.';
      document.getElementById('modalContentText').innerText = content;
      document.getElementById('modalTitleText').innerText = title || '상세 내용';
      document.getElementById('contentModal').style.display = 'flex';
    }
    function closeModal() {
      document.getElementById('contentModal').style.display = 'none';
    }
  </script>
</head>

<body>
<div class="main">
  <div class="sidebar">
    <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
  </div>

  <div class="content">
    <!-- 모달 -->
    <div id="contentModal">
      <div class="modal-box">
        <button type="button" class="close-btn" onclick="closeModal()">×</button>
        <h3 id="modalTitleText"></h3>
        <div id="modalContentText"></div>
        <div class="modal-footer">
          <button type="button" onclick="closeModal()">닫기</button>
        </div>
      </div>
    </div>

    <!-- 제목바 -->
    <div class="page-titlebar">
      <h2>연구개발 과제 목록</h2>
      <div class="btn-group">
        <a href="rdform.do" class="btn-register"><i class="fi fi-rs-add-document"></i>신규 등록</a>
      </div>
    </div>

    <!-- 테이블 -->
    <table>
      <thead>
        <tr>
          <th>연구ID</th>
          <th>담당자</th>
          <th>모델</th>
          <th>유형</th>
          <th>제목</th>
          <th>상태</th>
          <th>등록일</th>
          <th>수정일</th>
          <th>수정/삭제</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="vo" items="${list}">
          <tr>
            <td>${vo.researchId}</td>
            <td>${vo.userId}</td>
            <td>${vo.modelId}</td>
            <td>${vo.researchType}</td>
            <td>
              <a href="#" onclick="showContent('${vo.content}', '${vo.researchTitle}'); return false;">
                ${vo.researchTitle}
              </a>
            </td>
            <td>${vo.status}</td>
            <td><fmt:formatDate value="${vo.regDate}" pattern="yyyy-MM-dd"/></td>
            <td><fmt:formatDate value="${vo.updateDate}" pattern="yyyy-MM-dd"/></td>
            <td>
              <div class="btn-group">
                <a href="rdform.do?researchId=${vo.researchId}" class="btn-edit">수정</a>
                <form action="delete" method="post" style="display:inline;">
                  <input type="hidden" name="researchId" value="${vo.researchId}">
                  <button type="submit" class="btn-delete" onclick="return confirm('삭제하시겠습니까?');">삭제</button>
                </form>
              </div>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty list}">
          <tr>
            <td colspan="9">등록된 과제가 없습니다.</td>
          </tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>
</body>
</html>
