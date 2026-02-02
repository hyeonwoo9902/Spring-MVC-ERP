<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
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
    <title>악세사리 검색</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 14px;
        }

        .search-area {
            margin-bottom: 10px;
        }

        .search-box {
            position: relative;
            display: inline-block;
        }

        .search-box input {
            padding-right: 35px; /* 아이콘 공간 */
            height: 32px;
            border: 1px solid #ccc;
            border-radius: 4px;
            width: 250px;
        }

        .search-box .search-btn {
            position: absolute;
            right: 5px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: none;
            cursor: pointer;
            font-size: 16px;
            color: #333;
            height: 24px;
            width: 24px;
            line-height: 24px;
        }

        table.excel-style {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
            font-size: 14px;
        }

        table.excel-style th,
        table.excel-style td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: left;
            vertical-align: top;
            word-break: break-word;
        }

        table.excel-style th {
            background-color: #f2f2f2;
            font-weight: bold;
        }

        table.excel-style tr:hover {
            background-color: #f9f9f9;
        }
    </style>
    <script src="/erp/resources/js/httpRequest.js"></script>
    <script>
        // 검색 Ajax
        function searchAcc(f) {
            let url = "search_acc.do";
            let param = "search_text=" + f.search_text.value + "&sel_type=" + f.sel_type.value;
            sendRequest(url, param, resultFnAcc, "post");
        }

        function resultFnAcc() {
            if (xhr.readyState == 4 && xhr.status == 200) {
                document.getElementById("acc_list_body").innerHTML = xhr.responseText;
            }
        }

        // 선택 시 부모창에 값 전달
        function sel_send(id, name) {
            if (window.opener && !window.opener.closed) {
                window.opener.insertModel(id, name);
                window.close();
            }
        }
        
        function searchAccWithPage(page) {
            let f = document.forms[0];
            let url = "search_acc.do";
            let param =
                "search_text=" + encodeURIComponent(f.search_text.value) +
                "&sel_type=" + encodeURIComponent(f.sel_type.value) +
                "&page=" + page;

            sendRequest(url, param, resultFnAcc, "post");
        }
        
    </script>
</head>
<body>
    <h2>🛠️ 악세사리 정보</h2>
    <form class="search-area" onsubmit="return false;">
        <select name="sel_type">
            <option value="accessories_id">코드</option>
            <option value="accessories_name">이름</option>
        </select>

        <div class="search-box">
            <input name="search_text" placeholder="검색어 입력 후 돋보기 클릭">
            <button type="button" class="search-btn" onclick="searchAcc(this.form)">🔍</button>
        </div>
    </form>

    <table class="excel-style" id="acc_table">
        <thead>
            <tr>
                <th style="width: 20%;">코드</th>
                <th style="width: 30%;">이름</th>
                <th style="width: 50%;">설명</th>
            </tr>
        </thead>
        <tbody id="acc_list_body">
            <jsp:include page="acc_list_search.jsp"/>
        </tbody>
    </table>
</body>
</html>
