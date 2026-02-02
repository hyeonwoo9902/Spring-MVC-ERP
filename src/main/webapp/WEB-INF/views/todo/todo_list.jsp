<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>일정 목록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css" />
<link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
<link rel="stylesheet" href="/erp/resources/css/todo_style.css" />

<!-- 이모지 css -->
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-bold-straight/css/uicons-bold-straight.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">

<!-- FullCalendar CSS & JS -->
<link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.11/index.global.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.11/index.global.min.js"></script>

<script>
document.addEventListener('DOMContentLoaded', function () {
  // 초기 날짜 설정
  const initialYear = '${year != null ? year : ""}';
  const initialMonth = '${month != null ? month : ""}';
  let initialDate = new Date();
  if(initialYear && initialMonth) {
    initialDate = new Date(parseInt(initialYear), parseInt(initialMonth) - 1, 1);
  }

  // FullCalendar 초기화
  const calendarEl = document.getElementById('calendar');
  if (calendarEl) {
    const calendar = new FullCalendar.Calendar(calendarEl, {
      initialView: 'dayGridMonth',
      locale: 'ko',
      initialDate: initialDate,
      headerToolbar: {
        left: 'prev,next today',
        center: 'title',
        right: ''
      },
      dateClick: function (info) {
        const date = new Date(info.dateStr);
        const year = date.getFullYear();
        const month = ('0' + (date.getMonth() + 1)).slice(-2);
        const day = ('0' + date.getDate()).slice(-2);
        window.location.href = 'todo.do?year=' + year + '&month=' + month + '&day=' + day;
      }
    });

    calendar.on('datesSet', function(info) {
      const viewStart = info.view.currentStart;
      const viewEnd = info.view.currentEnd;
      const today = new Date();
      const btnToday = document.querySelector('.fc-today-button');
      if(btnToday) {
        btnToday.disabled = today >= viewStart && today < viewEnd;
      }
    });

    calendar.render();
  }

  // 모달 열기
  window.openModal = function(todo_id, content, status) {
    document.getElementById("edit_todo_id").value = todo_id;
    document.getElementById("edit_content").value = content;
    document.getElementById("edit_status").value = status;
    document.getElementById("myModal").style.display = "flex";
  }

  // 모달 닫기
  window.closeModal = function() {
    document.getElementById("myModal").style.display = "none";
  }

  // 수정 AJAX
  const editForm = document.getElementById("editForm");
  if(editForm){
    editForm.addEventListener("submit", function(e) {
      e.preventDefault();
      const todo_id = document.getElementById("edit_todo_id").value;
      const content = document.getElementById("edit_content").value;
      const status = document.getElementById("edit_status").value;

      const param = "todo_id=" + encodeURIComponent(todo_id) +
                    "&content=" + encodeURIComponent(content) +
                    "&status=" + encodeURIComponent(status);

      const xhr = new XMLHttpRequest();
      xhr.open("POST", "<c:url value='/todo_update.do' />", true);
      xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
      xhr.onreadystatechange = function() {
        if (xhr.readyState === 4 && xhr.status === 200 && xhr.responseText.trim() === "완료") {
          alert("수정 완료!");
          closeModal();
          location.reload();
        } else if (xhr.readyState === 4 && xhr.status === 200) {
          alert("수정 실패: " + xhr.responseText);
        }
      };
      xhr.send(param);
    });
  }

  // 등록 AJAX
  window.todoSetup = function(form){
    const param = "todo_year=" + encodeURIComponent(form.todo_year.value) +
                  "&todo_month=" + encodeURIComponent(form.todo_month.value) +
                  "&todo_day=" + encodeURIComponent(form.todo_day.value) +
                  "&content=" + encodeURIComponent(form.content.value);

    const xhr = new XMLHttpRequest();
    xhr.open("POST", "todo_insert.do", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    xhr.onreadystatechange = function() {
      if (xhr.readyState === 4 && xhr.status === 200 && xhr.responseText.trim() === "완료") {
        location.reload();
      }
    };
    xhr.send(param);
  }
});
</script>
</head>
<body>

<div class="main">
  <div class="sidebar"><%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %></div>
  
  <div class="content">
    <!-- ✅ 달력과 todo를 flex로 배치 -->
    <div class="main-container">
      <!-- 달력 영역 -->
      <div class="calendar-container">
        <div id="calendar"></div>
      </div>

      <!-- 일정 목록 영역 -->
      <div class="todo-container">
        <h3 class="todo-title">
          <c:choose>
            <c:when test="${not empty year && not empty month}">
              ${year}년 ${month}월 일정
            </c:when>
            <c:otherwise>
              전체 일정
            </c:otherwise>
          </c:choose>
        </h3>

        <div id="todo-list">
          <c:forEach var="vo" items="${list}">
            <div class="todo-item" id="todo-${vo.todo_id}">
              <div>${vo.content}</div>
              <div>${vo.todo_year}-${vo.todo_month}-${vo.todo_day}</div>
              <div>
                <c:choose>
                  <c:when test="${vo.status eq '완료'}">✅ 완료</c:when>
                  <c:otherwise>❌ 미완료</c:otherwise>
                </c:choose>
              </div>

              <div style="display:inline-block;">
                <button type="button" style="margin-right:5px;"
                        onclick="openModal('${vo.todo_id}', '${vo.content}', '${vo.status}')">수정</button>
                <form action="todo_delete.do" method="post"
                      onsubmit="return confirm('삭제할까요?');"
                      style="display:inline-block;">
                  <input type="hidden" name="todo_id" value="${vo.todo_id}">
                  <input type="hidden" name="year" value="${year}">
                  <input type="hidden" name="month" value="${month}">
                  <button type="submit">삭제</button>
                </form>
              </div>
            </div>
          </c:forEach>

          <c:if test="${empty list}">
            <p>해당 월의 일정이 없습니다.</p>
          </c:if>
        </div>

        <div id="todo-form">
          <form id="todoForm" onsubmit="return false;">
            <input type="hidden" name="todo_year" id="todo_year" value="${year}">
            <input type="hidden" name="todo_month" id="todo_month" value="${month}">
            <input type="hidden" name="todo_day" id="todo_day" value="${day}">
            <input type="text" name="content" placeholder="내용 입력" required>
            <button type="button" onclick="todoSetup(this.form)">
              <i class="fi fi-rr-calendar-lines-pen"></i>등록
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>

  <!-- 모달 -->
  <div id="myModal" class="modal">
    <div class="modal-content">
      <span class="close" onclick="closeModal()">&times;</span>
      <h2>일정 수정</h2>
      <form id="editForm">
        <input type="hidden" name="todo_id" id="edit_todo_id">
        <div>
          <label>내용:</label>
          <input type="text" name="content" id="edit_content" required>
        </div>
        <div>
          <label>상태:</label>
          <select name="status" id="edit_status">
            <option value="미완료">미완료</option>
            <option value="완료">완료</option>
          </select>
        </div>
        <button type="submit">수정</button>
      </form>
    </div>
  </div>
</div>

</body>
</html>
