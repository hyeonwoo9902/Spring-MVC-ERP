<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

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
    <title>구매품의입력</title>
    <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-regular-rounded/css/uicons-regular-rounded.css">
    <script src="/erp/resources/js/httpRequest.js"></script>

    <style>
    body {
      font-family: "Segoe UI", sans-serif;
      background-color: #f8f9fa;
      color: #232323;
      margin: 0;
      padding: 0;
    }

    #main {
      display: flex;
      min-height: 100vh;
    }

    .sidebar {
      width: 200px;
      background-color: #2f3542;
      color: #fff;
    }

    .content {
      flex: 1;
      padding: 20px;
    }

    /* 제목바 */
    .page-titlebar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: #4a5568;
      padding: 12px 20px;
      border-radius: 4px 4px 0 0;
      margin-bottom: 10px;
      color: #fff;
    }

    .page-titlebar h2 {
      margin: 0;
      font-size: 18px;
      font-weight: bold;
    }

    .page-titlebar .btn-group {
      display: flex;
      gap: 10px;
    }

    .page-titlebar .button-blue {
      background: #fff;
      color: #232323;
      border: none;
      padding: 6px 12px;
      font-weight: bold;
      border-radius: 4px;
      cursor: pointer;
    }

    .page-titlebar .button-blue:hover {
      background-color: #e1e1e1;
    }

    .input-box {
      display: grid;
      grid-template-columns: 120px 1fr 120px 1fr 120px 1fr;
      align-items: center;
      gap: 10px;
      background: #fff;
      padding: 15px;
      border: 1px solid #ddd;
      margin-bottom: 10px;
      border-radius: 4px;
    }

    .input-box input {
      padding: 6px;
      height: 32px;
      border: 1px solid #ccc;
      border-radius: 3px;
      font-size: 14px;
    }

    .button-blue {
      background: none;
      border: none;
      color: #232323;
      font-weight: bold;
      padding: 6px 10px;
      cursor: pointer;
      font-size: 14px;
    }

    .button-blue:hover {
      text-decoration: underline;
    }

    .action-buttons {
      margin: 10px 0;
      display: flex;
      gap: 10px;
    }

    .table-wrap {
      overflow-x: auto;
      border: 1px solid #ccc;
      background: #fff;
    }

    .table-wrap table {
      width: 100%;
      border-collapse: collapse;
      font-size: 13px;
    }

    .table-wrap thead {
      background-color: #f1f1f1;
    }

    .table-wrap th,
    .table-wrap td {
      border: 1px solid #ccc;
      padding: 6px;
      text-align: center;
    }

    .table-wrap input[type="text"],
    .table-wrap input[type="number"],
    .table-wrap input[type="date"] {
      width: 100%;
      box-sizing: border-box;
      padding: 5px;
      border: 1px solid #ddd;
      font-size: 13px;
      border-radius: 2px;
    }

    .table-wrap tbody tr:hover {
      background-color: #eef6ff;
    }

    .delete-btn {
      background: none;
      border: none;
      color: red;
      font-weight: bold;
      cursor: pointer;
    }
    </style>

      <script>
	        let selectedTD = null;
	        let rowIndex = 0;
	
	        function addRow() {
	            let table = document.getElementById("to_add");
	            let newRow = table.insertRow();
	            let field = ["model_id", "model_name", "unit", "procurement", "business_id",
	            		"deli_date", "amount", "currency", "exchange_rate", "cost", "remark"];
	
	            // 삭제 버튼
	            let deleteCell = newRow.insertCell();
	            let deleteBtn = document.createElement("input");
	            deleteBtn.type = "button";
	            deleteBtn.value = "삭제";
	            deleteBtn.className = "delete-btn";
	            deleteBtn.onclick = function () {
	                deleteRow(this);
	            };
	            deleteCell.appendChild(deleteBtn);
	
	            // 나머지 필드
	            for (let i = 0; i < field.length; i++) {
	                let cell = newRow.insertCell();
	                let input;
	                if (field[i] === "model_id" || field[i] === "model_name") {
	                    input = document.createElement("input");
	                    input.type = "text";
	                    input.ondblclick = function () {
	                        modelSelect(this);
	                    };
	                } else if (field[i] === "deli_date") {
	                    input = document.createElement("input");
	                    input.type = "date";
	                } else if (["amount", "exchange_rate", "cost"].includes(field[i])) {
	                    input = document.createElement("input");
	                    input.type = "number";
	                } else {
	                    input = document.createElement("input");
	                    input.type = "text";
	                }
	                input.name = "insertList[" + rowIndex + "]." + field[i];
	                cell.appendChild(input);
	            }
	
	            rowIndex++;
	        }
	
	        function deleteRow(btn) {
	            let row = btn.closest("tr");
	            if (row) {
	                row.remove();
	                reIndexRow();
	            }
	        }
	
	        function reIndexRow() {
	            let rows = document.getElementById("to_add").rows;
	            for (let i = 0; i < rows.length; i++) {
	                let inputs = rows[i].querySelectorAll("input");
	                inputs.forEach(input => {
	                    let nameParts = input.name.split(".");
	                    if (nameParts.length === 2) {
	                        input.name = "insertList[" + i + "]." + nameParts[1];
	                    }
	                });
	            }
	            rowIndex = rows.length;
	        }
	
	        function modelSelect(td) {
	            selectedTD = td;
	            window.open('pr_select_pop.do', 'costpop', 'width=900,height=600');
	        }
	
	        function setSelectedItem(model_id, model_name, business_id, unit, procurement, currency, cost) {
	            let row = selectedTD.closest("tr");
	            row.querySelector("input[name$='.model_id']").value = model_id;
	            row.querySelector("input[name$='.model_name']").value = model_name;
	            row.querySelector("input[name$='.business_id']").value = business_id;
	            row.querySelector("input[name$='.unit']").value = unit;
	            row.querySelector("input[name$='.procurement']").value = procurement;
	            row.querySelector("input[name$='.currency']").value = currency;
	            row.querySelector("input[name$='.cost']").value = cost;
	        }
	
	        function uploadPR() {
	            let pr_dataForm = new FormData(document.getElementById("pr_dataForm"));
	            let url = "insert_pr.do";
	            let param = "user_id=" + pr_dataForm.get("user_id") + "&department_id=" + pr_dataForm.get("department_id") + "&pickman=" + pr_dataForm.get("pickman");
	            sendRequest(url, param, resultPrFn, "post");
	        }
	
	        function resultPrFn() {
	            if (xhr.readyState == 4 && xhr.status == 200) {
	                let data = xhr.responseText;
	                let json = new Function("return " + data)();
	                if (json[0].result === 'succ') {
	                    insertPrDetail(json[0].pr_idx);
	                } else {
	                    alert("실패");
	                    return;
	                }
	            }
	        }
	
	        function insertPrDetail(pr_idx) {
	            let insertPrDetail = new FormData(document.getElementById("insertForm"));
	            let url = "insert_pr_detail.do";
	            let params = new URLSearchParams();
	            params.append("pr_idx", pr_idx);
	            for (let [key, value] of insertPrDetail.entries()) {
	                params.append(key, value);
	            }
	            sendRequest(url, params, resultPRDetail, "post");
	        }
	
	        function resultPRDetail() {
	            if (xhr.readyState == 4 && xhr.status == 200) {
	                let data = xhr.responseText;
	                if (data === 'succ') {
	                    alert("성공");
	                } else {
	                    alert("실패");
	                }
	            }
	        }
	        function validateAndUpload() {
	        	// 1) 상단 입력폼 검증
	            let headerForm = document.getElementById('pr_dataForm');
	            let dept = headerForm.department_id.value.trim();
	            let user = headerForm.user_id.value.trim();
	            let pick = headerForm.pickman.value.trim();

	            if (!dept) {
	              alert('품의부서를 입력해주세요.');
	              headerForm.department_id.focus();
	              return;
	            }
	            if (!user) {
	              alert('품의담당자를 입력해주세요.');
	              headerForm.user_id.focus();
	              return;
	            }
	            if (!pick) {
	              alert('수령담당자를 입력해주세요.');
	              headerForm.pickman.focus();
	              return;
	            }

	            // 2) 동적 테이블 행 검증
	            let tbody = document.getElementById('to_add');
	            let rows = tbody.rows;
	            if (rows.length === 0) {
	              alert('한 개 이상의 항목을 추가해주세요.');
	              return;
	            }

	            for (let i = 0; i < rows.length; i++) {
	              let rowNum = i + 1;  // 사용자에게 보여줄 행 번호
	              let row = rows[i];

	              let modelId = row.querySelector("input[name$='.model_id']").value.trim();
	              let modelName = row.querySelector("input[name$='.model_name']").value.trim();
	              let deliDate = row.querySelector("input[name$='.deli_date']").value.trim();
	              let amount  = row.querySelector("input[name$='.amount']").value.trim();

	              if (!modelId) {
	                alert(`행 ${rowNum}: model_id를 입력해주세요.`);
	                row.querySelector("input[name$='.model_id']").focus();
	                return;
	              }
	              if (!modelName) {
	                alert(`행 ${rowNum}: model_name을 입력해주세요.`);
	                row.querySelector("input[name$='.model_name']").focus();
	                return;
	              }
	              if (!deliDate) {
	                alert(`행 ${rowNum}: 납기일자를 입력해주세요.`);
	                row.querySelector("input[name$='.deli_date']").focus();
	                return;
	              }
	              if (!amount || isNaN(amount) || Number(amount) <= 0) {
	                alert(`행 ${rowNum}: 수량(amount)을 1 이상 입력해주세요.`);
	                row.querySelector("input[name$='.amount']").focus();
	                return;
	              }
	            }

	            // 3) 모두 통과하면 기존 uploadPR() 호출
	            uploadPR();
	          }
	        
	    </script>
</head>
<body>
<div id="main">
    <div class="sidebar">
        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
        <!-- ✅ 제목바 시작 -->
        <div class="page-titlebar">
            <h2>구매품의 입력</h2>
            <div class="btn-group">
                <button type="button" class="button-blue">기본단가 가져오기</button>
                <button type="button" class="button-blue">현재고 조회</button>
            </div>
        </div>

        <form class="input-box" id="pr_dataForm">
            <label>품의부서</label>
            <input type="text" name="department_id">
            <label>품의담당자</label>
            <input type="text" name="user_id">
            <label>수령담당자</label>
            <input type="text" name="pickman">
        </form>

        <div class="action-buttons">
            <input type="button" value="행 추가" class="button-blue" onclick="addRow()">
            <input type="button" value="등록" class="button-blue" onclick="validateAndUpload()">
        </div>

        <form id="insertForm">
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>삭제</th>
                        <th>model_id</th>
                        <th>model_name</th>
                        <th>unit</th>
                        <th>procurement</th>
                        <th>business_id</th>
                        <th>deli_date</th>
                        <th>amount</th>
                        <th>currency</th>
                        <th>exchange_rate</th>
                        <th>cost</th>
                        <th>remark</th>
                    </tr>
                    </thead>
                    <tbody id="to_add"></tbody>
                </table>
            </div>
        </form>
    </div>
</div>
</body>
</html>
