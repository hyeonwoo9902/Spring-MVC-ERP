<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>악세사리 등록</title>
<link rel="stylesheet" href="/erp/resources/css/reset.css">
<link rel="stylesheet" href="/erp/resources/css/pr/register_new_acc.css"/>
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
<link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-straight/css/uicons-regular-straight.css">
<script src="/erp/resources/js/httpRequest.js"></script>

<style>
.pagination button {
  border: none;
  background: #e2e8f0;
  padding: 4px 8px;
  margin: 4px;
  cursor: pointer;
  border-radius: 4px;
}
.pagination button:hover {
  background: #cbd5e0;
}
</style>

<script>
let currentTargetGroup = null;

function addGroup() {
  const container = document.getElementById("accContainer");
  const group = container.children[0].cloneNode(true);
  group.querySelectorAll("input").forEach(el => el.value = "");
  container.appendChild(group);
  updateIndexes();
}

function removeGroup(btn) {
  const container = document.getElementById("accContainer");
  if (container.children.length > 1) {
    btn.closest(".input-group").remove();
    updateIndexes();
  } else {
    alert("최소 1개는 유지되어야 합니다.");
  }
}

function updateIndexes() {
  const groups = document.querySelectorAll("#accContainer .input-group");
  groups.forEach((group, idx) => {
    group.querySelector('[data-name="model_id"]').setAttribute("name", "accessoryList[" + idx + "].model_id");
    group.querySelector('[data-name="accessories_name"]').setAttribute("name", "accessoryList[" + idx + "].accessories_name");
    group.querySelector('[data-name="accessories_info"]').setAttribute("name", "accessoryList[" + idx + "].accessories_info");
  });
}

function openModelSearchModal(btn) {
  currentTargetGroup = btn.closest(".input-group");
  document.getElementById("modelSearchModal").style.display = "flex";
}

function closeModelModal() {
  document.getElementById("modelSearchModal").style.display = "none";
  document.getElementById("modelSearchResults").innerHTML = "";
  document.getElementById("modelSearchInput").value = "";
}

function searchModels(page = 1) {
  const keyword = document.getElementById("modelSearchInput").value.trim();
  if (!keyword) return;

  const url = "search_model_for_acc.do";
  const param = "keyword=" + encodeURIComponent(keyword) + "&page=" + page + "&size=10";

  sendRequest(url, param, function () {
    if (xhr.readyState === 4 && xhr.status === 200) {
      const result = JSON.parse(xhr.responseText);
      const models = result.models || result;
      const total = result.total || models.length;
      const currentPage = result.page || page;
      const size = result.size || 10;

      const container = document.getElementById("modelSearchResults");
      container.innerHTML = "";

      models.forEach(model => {
        const div = document.createElement("div");
        div.className = "search-result-item";
        div.textContent = model.model_name + " (" + model.model_id + ")";
        div.onclick = function () {
          currentTargetGroup.querySelector('[data-name="model_id"]').value = model.model_id;
          currentTargetGroup.querySelector('[data-name="model_name"]').value = model.model_name;
          closeModelModal();
        };
        container.appendChild(div);
      });

      renderPagination(total, currentPage, size);
    }
  }, "POST");
}

function renderPagination(total, currentPage, size) {
	  const totalPages = Math.ceil(total / size);
	  const container = document.getElementById("modelSearchResults");

	  const pagination = document.createElement("div");
	  pagination.className = "pagination";
	  pagination.style.textAlign = "center";

	  let startPage = Math.floor((currentPage - 1) / 5) * 5 + 1;
	  let endPage = Math.min(startPage + 9, totalPages);

	  // << 첫 페이지
	  const firstBtn = document.createElement("button");
	  firstBtn.textContent = "<<";
	  firstBtn.disabled = currentPage === 1;
	  firstBtn.onclick = () => searchModels(1);
	  pagination.appendChild(firstBtn);

	  // < 이전 10개
	  const prevBtn = document.createElement("button");
	  prevBtn.textContent = "<";
	  prevBtn.disabled = startPage === 1;
	  prevBtn.onclick = () => searchModels(startPage - 1);
	  pagination.appendChild(prevBtn);

	  // 숫자 버튼 (최대 10개)
	  for (let i = startPage; i <= endPage; i++) {
	    const btn = document.createElement("button");
	    btn.textContent = i;
	    btn.style.background = (i === currentPage) ? "#4a5568" : "#fff";
	    btn.style.color = (i === currentPage) ? "#fff" : "#232323";
	    btn.onclick = () => searchModels(i);
	    pagination.appendChild(btn);
	  }

	  // > 다음 10개
	  const nextBtn = document.createElement("button");
	  nextBtn.textContent = ">";
	  nextBtn.disabled = endPage === totalPages;
	  nextBtn.onclick = () => searchModels(endPage + 1);
	  pagination.appendChild(nextBtn);

	  // >> 마지막 페이지
	  const lastBtn = document.createElement("button");
	  lastBtn.textContent = ">>";
	  lastBtn.disabled = currentPage === totalPages;
	  lastBtn.onclick = () => searchModels(totalPages);
	  pagination.appendChild(lastBtn);

	  container.appendChild(pagination);
	}


function validateAndSubmit() {
  const groups = document.querySelectorAll("#accContainer .input-group");
  for (let i = 0; i < groups.length; i++) {
    const modelId = groups[i].querySelector('[data-name="model_id"]').value;
    const accName = groups[i].querySelector('[data-name="accessories_name"]').value;
    if (!modelId || !accName.trim()) {
      alert((i + 1) + "번째 행의 모델 또는 악세사리명을 입력해주세요.");
      return;
    }
  }
  document.getElementById("accForm").submit();
}

window.onload = function () {
  updateIndexes();
};
</script>
</head>
<body>
<div class="main">
  <div class="sidebar">
    <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
  </div>
  <div class="content">

    <!-- 제목바 -->
    <div class="page-titlebar">
      <h2>악세사리 등록</h2>
      <div class="btn-group">
        <button type="button" onclick="addGroup()">+ 행 추가</button>
        <button type="button" onclick="validateAndSubmit()">악세사리 등록</button>
      </div>
    </div>

    <!-- 등록 폼 -->
    <form id="accForm" action="insert_accessory.do" method="post">
      <div id="accContainer">
        <div class="input-group">
          <div class="form-grid">
            <label>모델명</label>
            <input type="text" data-name="model_name" placeholder="모델명" readonly />
            <input type="hidden" data-name="model_id" name="accessoryList[0].model_id" />
            <button type="button" class="search" onclick="openModelSearchModal(this)">
              <i class="fi fi-rr-search"></i>
            </button>

            <label>악세사리명</label>
            <input type="text" data-name="accessories_name" name="accessoryList[0].accessories_name" />

            <label>악세사리 정보</label>
            <input type="text" data-name="accessories_info" name="accessoryList[0].accessories_info" />
          </div>
          <button type="button" class="remove-btn" onclick="removeGroup(this)">삭제</button>
        </div>
      </div>
    </form>
  </div>
</div>

<!-- 모델 검색 모달 -->
<div id="modelSearchModal" class="modal-overlay">
  <div class="modal-content">
    <h3>모델 검색</h3>
    <input type="text" id="modelSearchInput" placeholder="모델명 키워드" />
    <button class="regi" onclick="searchModels()">검색</button>
    <button class="remove" onclick="closeModelModal()">닫기</button>
    <div id="modelSearchResults"></div>
  </div>
</div>
</body>
</html>
