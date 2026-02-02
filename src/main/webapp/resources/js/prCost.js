let selectedTd = null;
let insertRowIndex = 0;
let insertAccRowIndex = 0;
let currentSearchStatus = 'model';
// ====== 모델 테이블 더블클릭 ======
window.addEventListener('DOMContentLoaded', function () {
    const costView = document.getElementById('cost_view');
    if (costView) {
        costView.addEventListener('dblclick', function (e) {
            let td = e.target.closest('td');
            if (!td) return;
            selectedTd = td;
            let colIndex = td.cellIndex;
            if (colIndex === 1 || colIndex === 2) {
                let inputElem = td.querySelector('input');
                let modelId = inputElem ? inputElem.value : undefined;
                m_sel(modelId, 'model'); // ✅ 모델 팝업
            }
        });
    }
});

// ====== 모델 행 추가 ======
function addRow() {
    let table = document.getElementById("cost_new");
    let newRow = table.insertRow();
    let rowIndex = insertRowIndex++;
    let fields = ["remove","model_id","model_name","business_id","unit","procurement","currency","cost","validfrom","user_name"];

    fields.forEach((name) => {
        let cell = newRow.insertCell();
        if (name === "remove") {
            let btn = document.createElement("button");
            btn.textContent = "삭제";
            btn.type = "button";
            btn.onclick = function () {
                Array.from(newRow.querySelectorAll('input')).forEach(input => input.name = "");
                table.deleteRow(newRow.rowIndex);
                reindexInsertRows();
            };
            cell.appendChild(btn);
        } else {
            let input = document.createElement("input");
            input.type = "text";
            input.name = 'insertList[' + rowIndex + '].' + name;
            if (["cost","business_id"].includes(name)) input.value = "0";
            if (name === "validfrom" || name === "user_name") input.readOnly = true;
            if (name === "model_name") input.value = "새 품명";
            cell.appendChild(input);
            if (name === "model_id" || name === "model_name") {
                cell.ondblclick = function () {
                    selectedTd = cell;
                    m_sel('', 'model'); // ✅ 모델 팝업
                };
            }
        }
    });
}

// ====== 모델 행 인덱스 재정렬 ======
function reindexInsertRows() {
    let table = document.getElementById("cost_new");
    let rows = table.rows;
    for (let i = 0; i < rows.length; i++) {
        let inputs = rows[i].querySelectorAll("input");
        inputs.forEach(input => {
            let nameParts = input.name.split(".");
            if (nameParts.length === 2) {
                let field = nameParts[1];
                input.name = 'insertList[' + i + '].' + field;
            }
        });
    }
    insertRowIndex = rows.length;
}

// ====== 악세사리 행 추가 ======
function addAccRow() {
    let table = document.getElementById("acc_new");
    let newRow = table.insertRow();
    let rowIndex = insertAccRowIndex++;
    let fields = ["remove","model_id","model_name","business_id","unit","procurement","currency","cost","validfrom","user_name"];

    fields.forEach((name) => {
        let cell = newRow.insertCell();
        if (name === "remove") {
            let btn = document.createElement("button");
            btn.textContent = "삭제";
            btn.type = "button";
            btn.onclick = function () {
                Array.from(newRow.querySelectorAll('input')).forEach(input => input.name = "");
                table.deleteRow(newRow.rowIndex);
                reindexAccInsertRows();
            };
            cell.appendChild(btn);
        } else {
            let input = document.createElement("input");
            input.type = "text";
            input.name = 'insertList[' + rowIndex + '].' + name;
            if (["cost","business_id"].includes(name)) input.value = "0";
            if (name === "validfrom" || name === "user_name") input.readOnly = true;
            if (name === "model_name") input.value = "새 악세사리";
            cell.appendChild(input);
            if (name === "model_id" || name === "model_name") {
                cell.ondblclick = function () {
                    selectedTd = cell;
                    m_sel('', 'acc'); // ✅ 악세사리 팝업
                };
            }
        }
    });
}

// ====== 악세사리 행 인덱스 재정렬 ======
function reindexAccInsertRows() {
    let table = document.getElementById("acc_new");
    let rows = table.rows;
    for (let i = 0; i < rows.length; i++) {
        let inputs = rows[i].querySelectorAll("input");
        inputs.forEach(input => {
            let nameParts = input.name.split(".");
            if (nameParts.length === 2) {
                let field = nameParts[1];
                input.name = 'insertList[' + i + '].' + field;
            }
        });
    }
    insertAccRowIndex = rows.length;
}

// ====== 팝업 열기 (모델/악세사리 분기) ======
function m_sel(value, type) {
    let url = (type === 'acc') ? "acc_pop.do?value=" + value : "cost_pop.do?value=" + value;
    window.open(url, "popup", "width=900,height=600,resizable=no");
}

// ====== 팝업에서 값 선택 시 ======
function insertModel(model_id, model_name) {
    if (selectedTd) {
        let row = selectedTd.parentElement;
        let modelIdInput = row.cells[1].querySelector('input');
        if (modelIdInput) modelIdInput.value = model_id;
        let modelNameInput = row.cells[2].querySelector('input');
        if (modelNameInput) modelNameInput.value = model_name;
    }
}

// ====== 모델 반영 ======
function updateDB() {
    let updateForm = new FormData(document.getElementById("updateForm"));
    let insertForm = new FormData(document.getElementById("insertForm"));
    let params = new URLSearchParams();
    for (let [key, value] of insertForm.entries()) params.append(key, value);
    for (let [key, value] of updateForm.entries()) params.append(key, value);
    sendRequest("upd_ins_cost.do", params.toString(), resultFn, "post");
}

function resultFn() {
    if (xhr.readyState === 4 && xhr.status === 200) {
        let data = xhr.responseText;
        if (data === "succ") {
            alert("성공");
            location.href = "pr_cost.do";
        } else {
            alert(data);
        }
    }
}

// ====== 모델 삭제 ======
function checkSelect() {
    let checkedBoxes = document.querySelectorAll('#cost_view .checkedBox:checked');
    let param = new URLSearchParams();
    let costIdxLists = Array.from(checkedBoxes).map(cb => {
        let tr = cb.closest('tr');
        let input = tr.querySelector('input[name$=".cost_idx"]');
        return input ? input.value : null;
    }).filter(v => v !== null);
    if (costIdxLists.length === 0) {
        alert("삭제할 항목을 선택해주세요.");
        return;
    }
    costIdxLists.forEach(costIdx => { param.append("costIdxList", costIdx); });
    sendRequest("delete_cost.do", param.toString(), deleteFn, "post");
}

function deleteFn() {
    if (xhr.readyState == 4 && xhr.status == 200) {
        let data = xhr.responseText;
        if (data == "succ") {
            location.href = "pr_cost.do";
        } else {
            alert("실패");
        }
    }
}

// ====== 악세사리 반영 ======
function updateAccDB() {
    let updateAccForm = new FormData(document.getElementById("updateAccForm"));
    let insertAccForm = new FormData(document.getElementById("insertAccForm"));
    let params = new URLSearchParams();
    for (let [k, v] of insertAccForm.entries()) params.append(k, v);
    for (let [k, v] of updateAccForm.entries()) params.append(k, v);
    sendRequest("upd_ins_acc_cost.do", params.toString(), resultAccFn, "post");
}

function resultAccFn() {
    if (xhr.readyState === 4 && xhr.status === 200) {
        let data = xhr.responseText;
        if (data === "succ") {
            alert("악세사리 단가 반영 성공");
            location.href = "pr_cost.do";
        } else {
            alert("악세사리 단가 반영 실패");
        }
    }
}

// ====== 악세사리 삭제 ======
function checkAccSelect() {
    let checkedBoxes = document.querySelectorAll('#acc_view .checkedBox:checked');
    let param = new URLSearchParams();
    let costIdxLists = Array.from(checkedBoxes).map(cb => {
        let tr = cb.closest('tr');
        let input = tr.querySelector('input[name$=".cost_idx"]');
        return input ? input.value : null;
    }).filter(v => v !== null);
    if (costIdxLists.length === 0) {
        alert("삭제할 악세사리 항목을 선택해주세요.");
        return;
    }
    costIdxLists.forEach(costIdx => { param.append("costIdxList", costIdx); });
    sendRequest("delete_cost.do", param.toString(), deleteAccFn, "post");
}

function deleteAccFn() {
    if (xhr.readyState === 4 && xhr.status === 200) {
        let data = xhr.responseText;
        if (data === "succ") {
            location.href = "pr_cost.do";
        } else {
            alert("악세사리 삭제 실패");
        }
    }
}

function searchCost(f) {
    // 탭 상태 확인
    let activeTab = document.querySelector('.tab-btn.active'); 
    let status = 'model'; // 기본값
    if (activeTab && activeTab.id === 'tab-btn-acc') {
        status = 'acc'; // 악세사리 탭이면 acc
    }
   currentSearchStatus = status;
    // 각 필드 값 읽기
    let fromDate    = f.from_date.value.trim();
    let toDate      = f.to_date.value.trim();
    let businessId  = f.business_id.value.trim();
    let procurement = f.procurement.value.trim();
    let userName    = f.user_name.value.trim();
    let modelName   = f.model_name.value.trim();
    let modelId     = f.model_id.value.trim();
    let unit        = f.unit.value.trim();
    let latestOnly  = f.latest_only.checked ? 'Y' : 'N';

    // 파라미터 조합
    let params = new URLSearchParams();
    params.append("status", status);  // ✅ 탭 상태 추가
    if (fromDate)    params.append("from_date", fromDate);
    if (toDate)      params.append("to_date", toDate);
    if (businessId)  params.append("business_id", businessId);
    if (procurement) params.append("procurement", procurement);
    if (userName)    params.append("user_name", userName);
    if (modelName)   params.append("model_name", modelName);
    if (modelId)     params.append("model_id", modelId);
    if (unit)        params.append("unit", unit);
    params.append("latest_only", latestOnly);

    // AJAX 호출
    sendRequest("search_cost.do", params.toString(), searchResultFn, "post");
}

function searchResultFn() {
    if (xhr.readyState === 4 && xhr.status === 200) {
        if (currentSearchStatus === 'model') {
            document.getElementById("cost_view").innerHTML = xhr.responseText;
        } else {
            document.getElementById("acc_view").innerHTML = xhr.responseText;
        }
    }
}