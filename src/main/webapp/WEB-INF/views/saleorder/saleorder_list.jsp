<%@ page contentType="text/html; charset=UTF-8" %>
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
    <title>Saleorder 관리</title>
    <link rel="stylesheet" href="/erp/resources/css/reset.css" />
    <link rel="stylesheet" href="/erp/resources/css/side_nav.css" />
	<link rel="stylesheet" href="/erp/resources/css/saleorder/saleorder_list.css"/>

    <script>
        function goDetail(orderId) {
            location.href = '${pageContext.request.contextPath}/saleorderdet_list.do?order_id=' + encodeURIComponent(orderId);
        }

        function handleSearchKeyDown(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                searchTable();
            }
        }

        function searchTable() {
            var form = document.forms["saleorderForm"];
            var keyword = form.querySelector('[name="search"]').value.toLowerCase();
            var trs = form.querySelectorAll('tbody tr');
            trs.forEach(function(tr) {
                var show = false;
                tr.querySelectorAll('td').forEach(function(td, i){
                    if(i === 0) return;
                    if(td.textContent.toLowerCase().indexOf(keyword) > -1) show = true;
                });
                tr.style.display = (show||!keyword)?'':'none';
            });
        }

        function checkAll(master) {
            var form = document.forms["saleorderForm"];
            var checks = form.querySelectorAll('input[type="checkbox"].rowcheck');
            checks.forEach(function(c) { c.checked = master.checked; });
        }

        function showModal() {
            document.getElementById('modal-title').innerText = 'Saleorder 등록';
            document.getElementById('modal-form').reset();
            document.getElementById('modal-form').action = '${pageContext.request.contextPath}/saleorder_insert.do';
            document.getElementById('modal-submit').innerText = '등록';
            document.getElementById('order_id').readOnly = true;
            <c:if test="${not empty nextOrderId}">
                document.getElementById('order_id').value = '${nextOrderId}';
            </c:if>
            document.getElementById('modal-bg').style.display='block';
            document.getElementById('modal').style.display='block';
        }

        function showEditModal() {
            var trs = document.querySelectorAll('form[name="saleorderForm"] tbody tr');
            var checkedRows = Array.from(trs).filter(function(tr){
                return tr.querySelector('.rowcheck').checked;
            });
            if (checkedRows.length === 0) {
                alert('수정할 행을 선택하세요.');
                return;
            }
            if (checkedRows.length > 1) {
                alert('한 번에 한 행만 수정할 수 있습니다.');
                return;
            }
            var tds = checkedRows[0].querySelectorAll('td');
            document.getElementById('modal-title').innerText = 'Saleorder 수정';
            document.getElementById('modal-form').action = '${pageContext.request.contextPath}/saleorder_update.do';
            document.getElementById('modal-submit').innerText = '저장';
            document.getElementById('order_id').value = tds[1].textContent.trim();
            document.getElementById('order_id').readOnly = true;
            document.getElementById('order_day').value = tds[2].getAttribute("data-value") || '';
            document.getElementById('shipment_date').value = tds[3].getAttribute("data-value") || '';
            document.getElementById('order_status').value = tds[4].textContent.trim();
            document.getElementById('order_type').value = tds[5].textContent.trim();
            document.getElementById('user_id').value = tds[6].getAttribute("data-userid") || '';
            document.getElementById('business_id').value = tds[7].getAttribute("data-bizid") || '';
            document.getElementById('remark').value = tds[8].textContent.trim();
            document.getElementById('modal-bg').style.display='block';
            document.getElementById('modal').style.display='block';
        }

        function hideModal() {
            document.getElementById('modal-bg').style.display='none';
            document.getElementById('modal').style.display='none';
        }

        function deleteChecked() {
            var form = document.forms["saleorderForm"];
            var checked = form.querySelectorAll('.rowcheck:checked');
            if(checked.length === 0) { alert('삭제할 행을 선택하세요'); return;}
            if(!confirm('정말 삭제하시겠습니까?')) return;
            form.action = '${pageContext.request.contextPath}/saleorder_delete.do';
            form.submit();
        }
    </script>
</head>
<body>
<div class="main">
    <div class="sidebar">
        <%@ include file="/WEB-INF/views/sidebar/sidebar.jsp" %>
    </div>
    <div class="content">
        <div class="table-area">
            <!-- 제목바 + 버튼 -->
            <div class="page-titlebar">
                <h2>수주서 목록</h2>
                <div class="btn-group">
                    <button type="button" onclick="showModal()">등록</button>
                    <button type="button" onclick="showEditModal()">수정</button>
                    <button type="button" onclick="deleteChecked()">삭제</button>
                </div>
            </div>


            <form name="saleorderForm" method="post">
            <!-- 검색창 -->
            <div class="search-box">
                <input type="text" name="search" placeholder="검색어 입력 (order_id, user_id 등)" onkeydown="handleSearchKeyDown(event)" />
            </div>
            
            
                <table>
                    <thead>
                        <tr>
                            <th><input type="checkbox" onclick="checkAll(this)"></th>
                            <th>order_id</th>
                            <th>order_day</th>
                            <th>shipment_date</th>
                            <th>order_status</th>
                            <th>order_type</th>
                            <th>user_id (user_name)</th>
                            <th>business_id</th>
                            <th>remark</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="vo" items="${saleorderList}">
                            <tr onclick="goDetail('${vo.order_id}')" style="cursor:pointer;">
                                <td><input type="checkbox" class="rowcheck" name="checked_id" value="${vo.order_id}" onclick="event.stopPropagation();"/></td>
                                <td>${vo.order_id}</td>
                                <td data-value="<fmt:formatDate value='${vo.order_day}' pattern='yyyy-MM-dd'/>">
                                    <fmt:formatDate value="${vo.order_day}" pattern="yyyy.MM.dd"/>
                                </td>
                                <td data-value="<fmt:formatDate value='${vo.shipment_date}' pattern='yyyy-MM-dd'/>">
                                    <fmt:formatDate value="${vo.shipment_date}" pattern="yyyy.MM.dd"/>
                                </td>
                                <td>${vo.order_status}</td>
                                <td>${vo.order_type}</td>
                                <td data-userid="${vo.user_id}">
                                    <c:forEach var="user" items="${userList}">
                                        <c:if test="${user.user_id == vo.user_id}">
                                            ${user.user_id} (${user.user_name})
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td data-bizid="${vo.business_id}">
                                    <c:forEach var="biz" items="${bizList}">
                                        <c:if test="${biz.business_id == vo.business_id}">
                                            ${biz.business_id} (${biz.business_name})
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td>${vo.remark}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </form>
        </div>

        <!-- 모달 (등록 / 수정) -->
        <div id="modal-bg" class="modal-bg" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.18); z-index:100;" onclick="hideModal()"></div>
        <div id="modal" class="modal" style="display:none; position:fixed; top:50%; left:50%; transform:translate(-50%,-50%); background:#fff; border-radius:14px; box-shadow:0 8px 28px rgba(30,40,70,0.18); width: 430px; padding:22px 20px; z-index:101;">
            <button style="float:right; background:none; border:none; color:#aaa; font-size:2em; font-weight:bold; cursor:pointer; margin-top:-8px; margin-right:-10px;" type="button" onclick="hideModal()">&#10005;</button>
            <h3 id="modal-title">수주서 등록</h3>
            <form id="modal-form" method="post" action="${pageContext.request.contextPath}/saleorder_insert.do">
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">order_id*</label>
                    <input name="order_id" id="order_id" required readonly style="width:230px;"/>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">order_day*</label>
                    <input type="date" name="order_day" id="order_day" required style="width:230px;"/>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">shipment_date</label>
                    <input type="date" name="shipment_date" id="shipment_date" style="width:230px;"/>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">order_status</label>
                    <select name="order_status" id="order_status" required style="width:230px;">
                        <option value="">선택</option>
                        <option value="접수">접수</option>
                        <option value="진행중">진행중</option>
                        <option value="완료">완료</option>
                    </select>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">order_type</label>
                    <select name="order_type" id="order_type" required style="width:230px;">
                        <option value="">선택</option>
                        <option value="중개">중개</option>
                        <option value="생산판매">생산판매</option>
                    </select>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">user_id</label>
                    <select name="user_id" id="user_id" required style="width:230px;">
                        <option value="">선택</option>
                        <c:forEach var="user" items="${userList}">
                            <c:if test="${user.department_id == 50}">
                                <option value="${user.user_id}">${user.user_id} (${user.user_name})</option>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">business_id</label>
                    <select name="business_id" id="business_id" required style="width:230px;">
                        <option value="">선택</option>
                        <c:forEach var="biz" items="${bizList}">
                            <option value="${biz.business_id}">${biz.business_id} (${biz.business_name})</option>
                        </c:forEach>
                    </select>
                </div>
                <div style="margin-bottom:10px;">
                    <label style="display:inline-block;width:90px;">remark</label>
                    <input name="remark" id="remark" style="width:230px;"/>
                </div>
                <div style="text-align:right;">
                    <button class="btn save" type="submit" id="modal-submit">등록</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
