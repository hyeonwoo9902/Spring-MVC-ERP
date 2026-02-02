<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>

<c:if test="${ empty sessionScope.loginUser }">
  <script>
    alert("로그인 후 이용하세요");
    location.href = "${pageContext.request.contextPath}/login.do";
  </script>
</c:if>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>거래처 등록</title>

  <!-- 공통 css -->
  <link rel="stylesheet" href="/erp/resources/css/reset.css" />
  <link rel="stylesheet" href="/erp/resources/css/sale/btob.css" />

  <!-- 아이콘 -->
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css" />
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css" />

  <!-- Ajax -->
  <script src="/erp/resources/js/httpRequest.js"></script>

  <!-- =========================================================
       수정 모달 전용 스타일 (#editModal 범위로만 적용)
       다른 레이아웃/스타일은 절대 변경하지 않음
       ========================================================= -->
  <style>
    /* 오버레이 */
    #editModal.modal {
      position: fixed;
      inset: 0;
      display: none;               /* JS 토글 */
      background: rgba(15, 23, 42, 0.45);
      z-index: 9999;
      padding: 24px;
      box-sizing: border-box;
      overflow: auto;              /* 내용 길면 스크롤 */
      animation: em-fade 0.18s ease-out;
    }

    /* 컨텐츠 카드 */
    #editModal .modal-content {
      position: relative;
      width: 560px;
      max-width: 100%;
      margin: auto;
      background: #ffffff;
      border: 1px solid #e5e7eb;
      border-radius: 12px;
      box-shadow:
        0 24px 48px rgba(2, 6, 23, 0.20),
        0  8px 20px rgba(2, 6, 23, 0.12);
      overflow: hidden;
      animation: em-scale 0.18s ease-out;
    }

    /* 헤더 타이틀 */
    #editModal .modal-content h3 {
      margin: 0;
      padding: 14px 16px;
      font-size: 16px;
      font-weight: 700;
      color: #ffffff;
      background: #4a5568;         /* 슬레이트 */
      border-bottom: 1px solid #e5e7eb;
    }

    /* 닫기 버튼 */
    #editModal .close {
      position: absolute;
      top: 10px;
      right: 12px;
      width: 34px;
      height: 34px;
      line-height: 34px;
      text-align: center;
      font-size: 22px;
      color: #ffffff;
      cursor: pointer;
      border-radius: 8px;
      user-select: none;
    }
    #editModal .close:hover {
      background: rgba(255, 255, 255, 0.12);
    }

    /* 폼 래핑 */
    #editModal #editForm {
      padding: 16px;
      background: #ffffff;
    }

    /* 기존 마크업(label + input + br) 정렬 */
    #editModal #editForm label {
      display: grid;
      grid-template-columns: 120px 1fr;
      align-items: center;
      gap: 10px;
      margin: 10px 0;
      color: #232323;
      font-weight: 600;
      font-size: 13px;
    }
    #editModal #editForm br {
      display: none;
    }

    /* 입력 요소 */
    #editModal #editForm input[type="text"],
    #editModal #editForm input[type="date"],
    #editModal #editForm select {
      width: 100%;
      height: 36px;
      padding: 0 10px;
      box-sizing: border-box;
      background: #ffffff;
      border: 1px solid #e5e7eb;
      border-radius: 8px;
      color: #0f172a;
      font-weight: 500;
      outline: none;
      transition:
        border-color 0.16s ease,
        box-shadow   0.16s ease;
    }

    /* 읽기 전용 */
    #editModal #editForm input[readonly] {
      background: #f1f5f9;
      color: #475569;
    }

    /* 포커스 */
    #editModal #editForm input[type="text"]:focus,
    #editModal #editForm input[type="date"]:focus,
    #editModal #editForm select:focus {
      border-color: #cbd5e1;
      box-shadow: 0 0 0 3px rgba(51, 65, 85, 0.18);
    }

    /* 비고 */
    #editModal #editForm input[name="remark"] {
      height: 40px;
    }

    /* 제출 버튼 */
    #editModal #editForm button[type="button"] {
      width: 100%;
      height: 40px;
      margin-top: 6px;
      background: #232323;
      color: #ffffff;
      border: none;
      border-radius: 10px;
      font-weight: 700;
      letter-spacing: 0.2px;
      cursor: pointer;
      transition:
        filter   0.12s ease,
        transform 0.02s ease;
    }
    #editModal #editForm button[type="button"]:hover {
      filter: brightness(0.95);
    }
    #editModal #editForm button[type="button"]:active {
      transform: translateY(1px);
    }

    /* 애니메이션 */
    @keyframes em-fade {
      from { opacity: 0; }
      to   { opacity: 1; }
    }
    @keyframes em-scale {
      from {
        transform: translateY(-2px) scale(0.98);
        opacity: 0.96;
      }
      to {
        transform: translateY(0) scale(1);
        opacity: 1;
      }
    }
  </style>

  <!-- =========================================================
       페이지 스크립트 (기존 로직 유지, 포맷만 정리)
       ========================================================= -->
  <script>
    window.onload = function () {
      const url   = "btob_search.do";
      const param = "";
      sendRequest(url, param, searchResultFn, "post");
    };

    function register(f) {
      const user_id        = f.user_id.value.trim();
      const business_name  = f.business_name.value.trim();
      const business_user  = f.business_user.value.trim();
      const business_part  = f.business_part.value.trim();
      const business_addr  = f.business_addr.value.trim();
      const business_num   = f.business_num.value.trim();
      const business_deal  = f.business_deal.value.trim();

      if (user_id       === "") { alert("사용자 id를 입력하세요");   return; }
      if (business_name === "") { alert("거래처 명을 입력하세요");   return; }
      if (business_user === "") { alert("거래처 담당자를 입력하세요"); return; }
      if (business_part === "") { alert("거래처 종류를 입력하세요");   return; }
      if (business_addr === "") { alert("거래처 주소를 입력하세요");   return; }
      if (business_num  === "") { alert("거래처 번호를 입력하세요");   return; }
      if (business_deal === "") { alert("거래처 구분을 입력하세요");   return; }

      const url = "btob_insert.do";

      const param =
          "user_id="          + f.user_id.value
        + "&business_name="   + f.business_name.value
        + "&business_user="   + f.business_user.value
        + "&business_part="   + f.business_part.value
        + "&business_addr="   + f.business_addr.value
        + "&business_num="    + f.business_num.value
        + "&business_deal="   + f.business_deal.value
        + "&business_country="+ f.business_country.value
        + "&business_start="  + f.business_start.value
        + "&remark="          + f.remark.value;

      sendRequest(url, param, registerFn, "post");
    }

    function registerFn() {
      if (xhr.readyState === 4 && xhr.status === 200) {
        const data = xhr.responseText.trim();
        const json = new Function("return " + data)();

        if (json[0].result === "yes") {
          location.href = "btob_list.do";
        } else {
          alert("등록실패:");
        }
      }
    }

    // 삭제
    function deleteBtob(business_id) {
      if (!confirm("정말 삭제하시겠습니까?")) return;

      fetch("btob_delete.do?business_id=" + business_id)
        .then(res => res.text())
        .then(data => {
          const json = new Function("return " + data)();
          if (json[0].result === "yes") {
            alert("삭제성공");
            location.reload();
          } else {
            alert("삭제실패");
          }
        });
    }

    // 수정 모달 열기
    function openEditModal(business_id) {
      const modal = document.getElementById("editModal");
      modal.style.display = "block";

      const rows = document.querySelectorAll("table tr");
      for (let i = 1; i < rows.length; i++) {
        const btob = rows[i].children;
        if (btob[0].innerText == business_id) {
          const f = document.getElementById("editForm");
          f.business_id.value     = btob[0].innerText;
          f.user_id.value         = btob[1].innerText;
          f.business_name.value   = btob[2].innerText;
          f.business_user.value   = btob[3].innerText;
          f.business_part.value   = btob[4].innerText;
          f.business_addr.value   = btob[5].innerText;
          f.business_num.value    = btob[6].innerText;
          f.business_deal.value   = btob[7].innerText;
          f.business_country.value= btob[8].innerText;
          f.business_start.value  = btob[9].innerText;
          f.remark.value          = btob[10].innerText;
          break;
        }
      }
    }

    // 수정 모달 닫기
    function closeEditModal() {
      document.getElementById("editModal").style.display = "none";
    }

    // 수정 제출
    function updateBtob() {
      const f   = document.getElementById("editForm");
      const url = "btob_update.do";

      const param =
          "business_id="      + f.business_id.value
        + "&user_id="         + f.user_id.value
        + "&business_name="   + f.business_name.value
        + "&business_user="   + f.business_user.value
        + "&business_part="   + f.business_part.value
        + "&business_addr="   + f.business_addr.value
        + "&business_num="    + f.business_num.value
        + "&business_deal="   + f.business_deal.value
        + "&business_country="+ f.business_country.value
        + "&business_start="  + f.business_start.value
        + "&remark="          + f.remark.value;

      sendRequest(url, param, updateResultFn, "post");
    }

    function updateResultFn() {
      if (xhr.readyState === 4 && xhr.status === 200) {
        const data = xhr.responseText;
        const json = new Function("return " + data)();

        if (json[0].result === "yes") {
          alert("수정이 완료 되었습니다.");
          location.reload();
        } else {
          alert("수정실패");
        }
      }
    }

    // 검색
    function searchBtob() {
      const form = document.getElementById("searchForm");

      const param =
          "user_id="          + form.user_id.value
        + "&business_name="   + form.business_name.value
        + "&business_user="   + form.business_user.value
        + "&business_part="   + form.business_part.value
        + "&business_addr="   + form.business_addr.value
        + "&business_num="    + form.business_num.value
        + "&business_deal="   + form.business_deal.value
        + "&business_country="+ form.business_country.value
        + "&business_start="  + form.business_start.value
        + "&remark="          + form.remark.value;

      sendRequest("btob_search.do", param, searchResultFn, "post");
    }

    function searchResultFn() {
      if (xhr.readyState === 4 && xhr.status === 200) {
        const data = xhr.responseText;
        console.log("서버데이터:", data);
        const search_list = document.getElementById("search_list");
        search_list.innerHTML = data;
      }
    }
  </script>
</head>

<body>
  <div class="main">
    <!-- 사이드바 -->
    <div class="sidebar">
      <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>

    <!-- 메인 작업 영역 -->
    <div class="content">

      <!-- 상단 제목바 -->
      <div class="page-titlebar">
        <h2>거래처 등록</h2>
        <div class="btn-group">
          <button
            type="button"
            class="search-btn"
            onclick="searchBtob(document.getElementById('searchForm'))">
            <i class="fi fi-rr-search"></i> 조회
          </button>

          <button
            type="button"
            class="register-btn"
            onclick="register(document.getElementById('searchForm'))">
            <i class="fi fi-rs-add-document"></i> 등록
          </button>
        </div>
      </div>

      <!-- 입력폼 -->
      <form id="searchForm">
        <div class="form-box">

          <div class="form-row">
            <label>사용자 id</label>
            <select name="user_id">
              <option value="">--사원id선택--</option>
              <c:forEach var="emp" items="${userList}">
                <option value="${emp.user_id}">
                  ${emp.user_id} (${emp.user_name})
                </option>
              </c:forEach>
            </select>
          </div>

          <div class="form-row">
            <label>거래처명</label>
            <input type="text" name="business_name" />
          </div>

          <div class="form-row">
            <label>거래처 담당자</label>
            <input type="text" name="business_user" />
          </div>

          <div class="form-row">
            <label>거래처 종류</label>
            <select name="business_part">
              <option></option>
              <option>국내매출거래처</option>
              <option>수출매출거래처</option>
              <option>국내매입거래처</option>
              <option>해외매입거래처</option>
              <option>중개인</option>
              <option>소매구매</option>
              <option>소매매출</option>
              <option>기타</option>
            </select>
          </div>

          <div class="form-row">
            <label>거래처 주소</label>
            <input type="text" name="business_addr" />
          </div>

          <div class="form-row">
            <label>거래처 번호(연락처)</label>
            <input type="text" name="business_num" />
          </div>

          <div class="form-row">
            <label>거래구분</label>
            <select name="business_deal">
              <option></option>
              <option>매입</option>
              <option>매출</option>
              <option>일반</option>
            </select>
          </div>

          <div class="form-row">
            <label>국내 외 구분</label>
            <select name="business_country">
              <option></option>
              <option>국내</option>
              <option>해외</option>
            </select>
          </div>

          <div class="form-row">
            <label>영업게시일</label>
            <input type="date" name="business_start" />
          </div>

          <div class="form-row">
            <label>비고</label>
            <input type="text" name="remark" />
          </div>

        </div>
      </form>

      <!-- 검색 결과 테이블 -->
      <div class="table-container">
        <table>
          <tbody id="search_list">
            <!-- Ajax 결과가 삽입됩니다 -->
          </tbody>
        </table>
      </div>

      <!-- 수정 모달 -->
      <div id="editModal" class="modal" style="display:none;">
        <div class="modal-content">

          <span class="close" onclick="closeEditModal()">&times;</span>
          <h3>거래처 정보 수정</h3>

          <form id="editForm">
            <input type="hidden" name="business_id" />

            <label>
              사용자 ID:
              <input type="text" name="user_id" readonly />
            </label><br />

            <label>
              거래처명:
              <input type="text" name="business_name" />
            </label><br />

            <label>
              담당자:
              <input type="text" name="business_user" />
            </label><br />

            <label>
              거래처 종류:
              <select name="business_part">
                <option>국내매출거래처</option>
                <option>수출매출거래처</option>
                <option>국내매입거래처</option>
                <option>해외매입거래처</option>
                <option>중개인</option>
                <option>소매구매</option>
                <option>소매매출</option>
                <option>기타</option>
              </select>
            </label><br />

            <label>
              거래처 주소:
              <input type="text" name="business_addr" />
            </label><br />

            <label>
              거래처 번호:
              <input type="text" name="business_num" />
            </label><br />

            <label>
              거래구분:
              <select name="business_deal">
                <option>매입</option>
                <option>매출</option>
                <option>일반</option>
              </select>
            </label><br />

            <label>
              국내외 구분:
              <select name="business_country">
                <option>국내</option>
                <option>해외</option>
              </select>
            </label><br />

            <label>
              영업게시일:
              <input type="date" name="business_start" />
            </label><br />

            <label>
              비고:
              <input type="text" name="remark" />
            </label><br />

            <button type="button" onclick="updateBtob()">
              수정 완료
            </button>
          </form>

        </div>
      </div>
      <!-- /수정 모달 -->

    </div> <!-- /content -->
  </div>   <!-- /main -->
</body>
</html>
