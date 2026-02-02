<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>수주서 상세 목록</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />

    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: #f8f9fa;
            color: #232323;
            margin: 0;
            padding: 0;
        }

        .main {
            display: flex;
            min-height: 100vh;
        }

        .content {
            flex: 1;
            padding: 20px;
        }

        .page-titlebar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #4a5568;
            color: #fff;
            padding: 12px 20px;
            border-radius: 4px 4px 0 0;
            margin-bottom: 10px;
        }

        .page-titlebar h2 {
            margin: 0;
            font-size: 20px;
        }

        .btn-group {
            display: flex;
            align-items: center;
            gap: 8px;
        }

       
        .btn-group button {
            background: none;
            color: #fff;
            border: none;
            font-size: 14px;
            padding: 6px 10px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            table-layout: fixed;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
            word-wrap: break-word;
        }

        thead {
            background: #f1f3f5;
        }

        tbody tr:hover {
            background: #f8f9fa;
        }

        input[readonly] {
            background: #f3f3f3;
        }

        td input, td select {
            width: 100%;
            box-sizing: border-box;
        }
        
        button.text-btn {
		    background: none;
		    border: none;
		    color: #232323;
		    font-size: 14px;
		    padding: 0;
		    margin: 0 4px;
		    cursor: pointer;
		}
    </style>

    <script>
        // 단가 맵 구성
        const modelCostMap = {};
        <c:forEach var="m" items="${modelCostList}">
            modelCostMap['${m.model_id}'] = {
                unit: '${m.unit}',
                cost: '${m.cost}'
            };
        </c:forEach>

        function toggleAll(master) {
            document.querySelectorAll('input[name="detail_ids"]').forEach(box => {
                box.checked = master.checked;
            });
        }

        function addRow() {
            const tbody = document.getElementById('detailTbody');
            const order_id = '${order_id}';
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td></td>
                <td></td>
                <td><input type="text" name="order_id" value="${order_id}" readonly /></td>
                <td>
                    <select name="model_id" onchange="setUnitCost(this)" required>
                        <option value="">선택</option>
                        <c:forEach var="m" items="${modelCostList}">
                            <option value="${m.model_id}">${m.model_id}</option>
                        </c:forEach>
                    </select>
                </td>
                <td><input type="text" name="unit" readonly /></td>
                <td><input type="number" name="cost" step="0.01" readonly /></td>
                <td><input type="number" name="order_ea" required /></td>
                <td>
                    <button type="button" class="text-btn" onclick="submitRow(this)" >등록</button>
                    <button type="button" class="text-btn" onclick="deleteRow(this)">취소</button>
                </td>
            `;
            tbody.appendChild(tr);
        }

        function submitRow(btn) {
            const tr = btn.closest('tr');
            const model_id = tr.querySelector('select[name="model_id"]').value;
            if (!model_id) {
                alert("모델을 선택하세요.");
                return;
            }

            const form = document.createElement('form');
            form.method = 'post';
            form.action = 'saleorderdet_insert.do?model_id=' + model_id;

            tr.querySelectorAll('input, select').forEach(input => {
                const clone = input.cloneNode();
                clone.value = input.value;
                clone.name = input.name;
                form.appendChild(clone);
            });

            document.body.appendChild(form);
            form.submit();
        }

        function deleteRow(btn) {
            const tr = btn.closest('tr');
            if (tr) tr.remove();
        }

        function setUnitCost(select) {
            const tr = select.closest('tr');
            const model_id = select.value;
            const info = modelCostMap[model_id];
            tr.querySelector('input[name="unit"]').value = info ? info.unit : '';
            tr.querySelector('input[name="cost"]').value = info ? info.cost : '';
        }
    </script>
</head>
<body>
    <div class="main">
        <div class="sidebar">
            <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
        </div>
        <div class="content">
            <div class="page-titlebar">
                <h2>수주서 상세 목록</h2>
                <div class="btn-group">
                    <form id="deleteForm" method="post" action="saleorderdet_delete.do"
                          onsubmit="return confirm('정말 삭제하시겠습니까?');" style="display:flex; align-items:center; gap:8px;">
                        <input type="hidden" name="order_id" value="${order_id}" />
                        <button type="button" onclick="addRow()">행추가(등록)</button>
                        <button type="submit">선택삭제</button>
                    </form>
                </div>
            </div>

            <table>
                <thead>
                    <tr>
                        <th><input type="checkbox" onclick="toggleAll(this)"></th>
                        <th>DETAIL_ID</th>
                        <th>ORDER_ID</th>
                        <th>MODEL_ID</th>
                        <th>UNIT</th>
                        <th>COST</th>
                        <th>ORDER_EA</th>
                        <th>관리</th>
                    </tr>
                </thead>
                <tbody id="detailTbody">
                    <c:forEach var="det" items="${saleorderdetList}">
                        <tr>
                            <td><input type="checkbox" name="detail_ids" value="${det.detail_id}" form="deleteForm"></td>
                            <td>${det.detail_id}</td>
                            <td>${det.order_id}</td>
                            <td>${det.model_id}</td>
                            <td>${det.unit}</td>
                            <td>${det.cost}</td>
                            <td>${det.order_ea}</td>
                            <td></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty saleorderdetList}">
                        <tr>
                            <td colspan="8">데이터가 없습니다.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
