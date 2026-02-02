<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>품질검사 목록</title>
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/production/quality_list.css"/>
   <!-- 이모지 css 추가 -->
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
  <script>
    function searchSubmit() {
      document.getElementById('searchForm').submit();
    }
  </script>
</head>
<body>
  <div class="main">
    <%-- 사이드바 --%>
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>

    <%-- 본문 콘텐츠 --%>
    <div class="content">
      <!-- 제목바 -->
      <div class="page-titlebar">
        <h2>품질검사 목록</h2>
        <button onclick="searchSubmit()"><i class="fi fi-rr-search"></i>검색</button>
      </div>

      <!-- 검색 폼 -->
      <form id="searchForm" method="get" action="quality_list.do" class="search-condition">
        <div class="grid">
          <div>
            <label>검사일자</label>
            <input type="date" name="start_date">
          </div>
          <div>
            <label>~</label>
            <input type="date" name="end_date">
          </div>
          <div>
            <label>최종결과</label>
            <select name="final_result">
              <option value="">전체</option>
              <option value="PASS">PASS</option>
              <option value="FALL">FALL</option>
              <option value="대기">대기</option>
            </select>
          </div>
          <div>
            <label>생산ID</label>
            <input type="text" name="production_id">
          </div>
        </div>
      </form>

      <!-- 테이블 -->
      <table>
        <thead>
          <tr>
            <th>검사 ID</th>
            <th>생산 ID</th>
            <th>검사일자</th>
            <th>최종결과</th>
            <th>비고</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="test" items="${qualityList}">
            <tr ondblclick="location.href='quality_detail.do?test_id=${test.test_id}'">
              <td>${test.test_id}</td>
              <td>${test.production_id}</td>
              <td>${test.test_date}</td>
              <td>${test.final_result}</td>
              <td>${test.test_remark}</td>
            </tr>
          </c:forEach>
          <c:if test="${empty qualityList}">
            <tr>
              <td colspan="5">등록된 검사 정보가 없습니다.</td>
            </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</body>
</html>
